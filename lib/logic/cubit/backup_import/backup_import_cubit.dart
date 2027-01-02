import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:selfprivacy/logic/api_maps/graphql_maps/server_api/server_mutation_result.dart';
import 'package:selfprivacy/logic/models/backup_import.dart';
import 'package:selfprivacy/logic/models/hive/backblaze_bucket.dart';
import 'package:selfprivacy/logic/models/json/server_job.dart';

part 'backup_import_state.dart';

/// What the restore from another server's backup needs from the rest of the app. This fork.
abstract class BackupImportGateway {
  /// False: the server has to be updated first.
  Future<bool> isSupported();

  /// Storages of the other servers in this app, by domain.
  Map<String, BackblazeBucket> savedStorages();

  /// Null: Backblaze refuses this key.
  Future<BackblazeAccess?> openKey(
    final String keyId,
    final String applicationKey,
  );

  /// A key for this storage only, made with a key for the whole account.
  Future<BackblazeBucket> limitKey(final BackblazeBucket bucket);

  Future<ServerMutationResult<ImportSource>> connect(
    final BackblazeBucket bucket,
  );

  Future<ImportPreview> preview(
    final String settingsSnapshotId,
    final List<String> serviceSnapshotIds,
  );

  Future<ServerMutationResult<ServerJob>> restore(final ImportPlan plan);

  /// The app now knows this storage as this server's own.
  Future<void> keepStorage(final BackblazeBucket bucket);

  Future<void> disconnect();
}

typedef BackblazeStorage = ({String id, String name});

class BackblazeAccess {
  const BackblazeAccess({
    required this.keyId,
    required this.applicationKey,
    required this.storages,
    required this.isForWholeAccount,
  });

  final String keyId;
  final String applicationKey;
  final List<BackblazeStorage> storages;
  final bool isForWholeAccount;
}

class BackupImportCubit extends Cubit<BackupImportState> {
  BackupImportCubit({
    required this.gateway,
    required final bool hasOwnStorage,
    final String? serviceId,
  }) : super(
         BackupImportState(
           serviceId: serviceId,
           hasOwnStorage: hasOwnStorage,
           target: hasOwnStorage ? ImportTarget.own : ImportTarget.same,
         ),
       );

  final BackupImportGateway gateway;

  /// Only the answer to the newest question counts.
  int _previewNumber = 0;

  void _emit(final BackupImportState value) {
    if (!isClosed) {
      emit(value);
    }
  }

  /// Runs [action] with the page blocked; what it throws becomes a message on the page.
  Future<void> _busy(
    final Future<void> Function() action, {
    final String error = 'backup_import.error_unknown',
  }) async {
    if (state.isBusy) {
      return;
    }
    _emit(state.copyWith(isBusy: true, error: () => null));
    try {
      await action();
    } catch (_) {
      _emit(state.copyWith(error: () => error));
    } finally {
      _emit(state.copyWith(isBusy: false));
    }
  }

  Future<void> load() => _busy(() async {
    final saved = gateway.savedStorages();
    final supported = await gateway.isSupported();
    _emit(
      state.copyWith(
        savedStorages: saved,
        isSupported: () => supported,
        step: saved.isEmpty ? ImportStep.key : ImportStep.source,
      ),
    );
  }, error: 'basis.network_error');

  void enterAnotherKey() => _emit(state.copyWith(step: ImportStep.key));

  Future<void> openSavedStorage(final BackblazeBucket bucket) =>
      _connect(bucket, isForWholeAccount: false);

  /// [text]: what the other server's app copied with "Copy everything". False: it is something else.
  Future<bool> openSavedText(final String text) async {
    final bucket = SavedBackupAccess.decode(text);
    if (bucket == null) {
      return false;
    }
    await _connect(bucket, isForWholeAccount: false);
    return true;
  }

  Future<void> submitKey(final String keyId, final String applicationKey) =>
      _busy(() async {
        final access = await gateway.openKey(
          keyId.trim(),
          applicationKey.trim(),
        );
        if (access == null) {
          _emit(
            state.copyWith(error: () => 'initializing.backblaze_bad_key_error'),
          );
        } else if (access.storages.isEmpty) {
          _emit(state.copyWith(error: () => 'backup_import.no_storages'));
        } else {
          _emit(
            state.copyWith(
              access: () => access,
              storage: access.storages.length == 1
                  ? () => access.storages.single
                  : null,
              step: access.storages.length == 1
                  ? ImportStep.encryptionKey
                  : ImportStep.storage,
            ),
          );
        }
      }, error: 'basis.network_error');

  void chooseStorage(final BackblazeStorage storage) => _emit(
    state.copyWith(
      storage: () => storage,
      step: ImportStep.encryptionKey,
      error: () => null,
    ),
  );

  Future<void> submitEncryptionKey(final String text) async {
    final access = state.access!;
    final storage = state.storage!;
    await _connect(
      BackblazeBucket(
        bucketId: storage.id,
        bucketName: storage.name,
        applicationKeyId: access.keyId,
        applicationKey: access.applicationKey,
        encryptionKey:
            SavedBackupAccess.decode(text)?.encryptionKey ?? text.trim(),
      ),
      isForWholeAccount: access.isForWholeAccount,
    );
  }

  Future<void> _connect(
    final BackblazeBucket bucket, {
    required final bool isForWholeAccount,
  }) => _busy(() async {
    final result = await gateway.connect(bucket);
    final source = result.payload.value;
    if (result.outcome != ServerMutationOutcome.confirmed || source == null) {
      _emit(
        state.copyWith(
          error: () => result.code == 403
              ? 'backup_import.wrong_encryption_key'
              : 'backup_import.cannot_open_storage',
        ),
      );
      return;
    }
    final serviceId = state.serviceId;
    final hasSomething = serviceId == null
        ? source.newestPerService.isNotEmpty || source.moments.isNotEmpty
        : source.of(serviceId).isNotEmpty;
    if (!hasSomething) {
      _emit(state.copyWith(error: () => 'backup_import.no_backups'));
      return;
    }
    _emit(
      state.copyWith(
        bucket: () => bucket,
        isForWholeAccount: isForWholeAccount,
        source: () => source,
        step: ImportStep.moment,
      ),
    );
    if (serviceId != null) {
      _choose({serviceId: source.of(serviceId).first});
    } else if (source.behind.isNotEmpty || source.moments.isEmpty) {
      chooseNewestOfEach();
    } else {
      chooseMoment(source.moments.first);
    }
  });

  void chooseMoment(final ImportMoment moment) {
    _choose({settingsServiceId: moment.settings, ...moment.services});
    _emit(state.copyWith(moment: () => moment));
  }

  void chooseNewestOfEach() {
    final source = state.source!;
    _choose({
      if (source.moments.firstOrNull case final latest?)
        settingsServiceId: latest.settings,
      ...source.newestPerService,
    });
  }

  void _choose(final Map<String, ImportSnapshot> chosen) => _emit(
    state.copyWith(
      moment: () => null,
      chosen: chosen,
      ticked: chosen.keys.toSet(),
      addressConfirmed: false,
      useBackupTor: () => null,
      preview: () => null,
    ),
  );

  Future<void> confirmMoment() async {
    _emit(state.copyWith(step: ImportStep.select));
    await refreshPreview();
  }

  Future<void> chooseSnapshot(final ImportSnapshot snapshot) async {
    _emit(
      state.copyWith(
        moment: () => null,
        chosen: {...state.chosen, snapshot.serviceId: snapshot},
        ticked: {...state.ticked, snapshot.serviceId},
        // another backup of the settings can have another address
        addressConfirmed: snapshot.isSettings ? false : null,
        useBackupTor: snapshot.isSettings ? () => null : null,
      ),
    );
    await refreshPreview();
  }

  void tick(final String serviceId, {required final bool isTicked}) => _emit(
    state.copyWith(
      ticked: isTicked
          ? {...state.ticked, serviceId}
          : state.ticked.difference({serviceId}),
    ),
  );

  void tickUser(final String username, {required final bool isTicked}) => _emit(
    state.copyWith(
      untickedUsers: isTicked
          ? state.untickedUsers.difference({username})
          : {...state.untickedUsers, username},
    ),
  );

  void confirmAddress({required final bool isConfirmed}) =>
      _emit(state.copyWith(addressConfirmed: isConfirmed));

  void chooseTor({required final bool useBackup}) =>
      _emit(state.copyWith(useBackupTor: () => useBackup));

  void setDailyBackups({required final bool isOn}) =>
      _emit(state.copyWith(dailyBackups: isOn));

  void chooseTarget(final ImportTarget target) =>
      _emit(state.copyWith(target: target));

  void confirmOldServerIsOff({required final bool isOff}) =>
      _emit(state.copyWith(oldServerIsOff: isOff));

  /// Reads the address and the names out of the chosen backups. All of them, also what is not ticked now.
  Future<void> refreshPreview() async {
    final number = ++_previewNumber;
    final settings = state.settingsForPreview;
    if (settings == null) {
      _emit(state.copyWith(preview: () => null, previewFailed: false));
      return;
    }
    _emit(
      state.copyWith(
        preview: () => null,
        isReadingPreview: true,
        previewFailed: false,
      ),
    );
    ImportPreview? preview;
    try {
      preview = await gateway.preview(settings.id, [
        for (final snapshot in state.chosen.values)
          if (!snapshot.isSettings) snapshot.id,
      ]);
    } catch (_) {
      preview = null;
    }
    if (number != _previewNumber) {
      return;
    }
    _emit(
      state.copyWith(
        preview: () => preview,
        isReadingPreview: false,
        previewFailed: preview == null,
      ),
    );
  }

  void next() {
    final steps = state.laterSteps;
    final index = steps.indexOf(state.step);
    if (state.canContinue && index >= 0 && index + 1 < steps.length) {
      _emit(state.copyWith(step: steps[index + 1], error: () => null));
    }
  }

  /// False: there is no earlier page, so the wizard closes.
  bool back() {
    final previous = state.previousStep;
    if (previous == null || state.isBusy) {
      return false;
    }
    _emit(state.copyWith(step: previous, error: () => null));
    return true;
  }

  Future<void> start() => _busy(() async {
    final plan = state.plan;
    if (plan.continueInSameStorage && state.isForWholeAccount) {
      // the server must not keep a key that can delete every storage of the account
      final limited = await gateway.limitKey(state.bucket!);
      final connected = await gateway.connect(limited);
      if (connected.outcome != ServerMutationOutcome.confirmed) {
        throw StateError('The limited key does not open the storage.');
      }
      _emit(state.copyWith(bucket: () => limited, isForWholeAccount: false));
    }
    final result = await gateway.restore(plan);
    final job = result.payload.value;
    if (result.outcome == ServerMutationOutcome.rejected) {
      _emit(state.copyWith(error: () => 'backup_import.start_rejected'));
      return;
    }
    if (result.outcome != ServerMutationOutcome.confirmed || job == null) {
      _emit(state.copyWith(error: () => 'server_mutation.outcome_unknown'));
      return;
    }
    _emit(state.copyWith(job: () => job, step: ImportStep.progress));
  });

  /// From the server's list of jobs.
  Future<void> observeJobs(final Iterable<ServerJob> jobs) async {
    final current = state.job;
    if (current == null || current.status == JobStatusEnum.finished) {
      return;
    }
    for (final job in jobs) {
      if (job.uid == current.uid && job != current) {
        _emit(state.copyWith(job: () => job));
        if (job.status == JobStatusEnum.finished &&
            state.plan.continueInSameStorage) {
          await gateway.keepStorage(state.bucket!);
        }
      }
    }
  }

  /// After "one service failed": the same choices once more.
  void tryAgain() =>
      _emit(state.copyWith(job: () => null, step: ImportStep.review));

  /// Nothing was started: the server forgets the other storage and its key.
  Future<void> cancel() async {
    if (state.source == null || state.job != null) {
      return;
    }
    try {
      await gateway.disconnect();
    } catch (_) {
      // it stays connected, which changes nothing on the server
    }
  }
}
