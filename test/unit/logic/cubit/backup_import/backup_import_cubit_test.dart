import 'package:flutter_test/flutter_test.dart';
import 'package:selfprivacy/logic/cubit/backup_import/backup_import_cubit.dart';
import 'package:selfprivacy/logic/models/backup_import.dart';
import 'package:selfprivacy/logic/models/json/server_job.dart';

import '../../../../helpers/fixtures/backup_fixtures.dart';
import '../../../../helpers/fixtures/backup_import_fixtures.dart';

void main() {
  late FakeImportGateway gateway;
  late BackupImportCubit cubit;

  Future<void> open({
    final bool hasOwnStorage = false,
    final String? serviceId,
  }) async {
    cubit = BackupImportCubit(
      gateway: gateway,
      hasOwnStorage: hasOwnStorage,
      serviceId: serviceId,
    );
    addTearDown(cubit.close);
    await cubit.load();
    await cubit.openSavedStorage(gateway.saved.values.first);
  }

  setUp(() => gateway = FakeImportGateway());

  group('grouping', () {
    test('each service belongs to the nearest backup of the settings', () {
      final moments = aSource().moments;
      expect(moments, hasLength(2));
      expect(moments.first.services.keys, ['nextcloud']);
      expect(
        moments.last.services.keys,
        unorderedEquals(['nextcloud', 'gitea']),
      );
      expect(aSource().behind.single.serviceId, 'gitea');
    });

    test('a service far from any settings backup belongs to none', () {
      final source = ImportSource(
        locationName: 'x',
        snapshots: [
          aSnapshot(settingsServiceId, DateTime.utc(2027, 1, 2)),
          aSnapshot('gitea', DateTime.utc(2026, 12, 20)),
        ],
      );
      expect(source.moments.single.services, isEmpty);
      expect(source.newestPerService.keys, ['gitea']);
    });

    test('a service this server does not know is left out', () {
      final source = ImportSource(
        locationName: 'x',
        snapshots: [
          ImportSnapshot(
            id: '1',
            serviceId: 'gone',
            serviceName: 'Gone',
            createdAt: DateTime.utc(2027),
            isKnownService: false,
          ),
        ],
      );
      expect(source.newestPerService, isEmpty);
    });
  });

  test('the newest of each is preselected when a service is behind', () async {
    await open();
    expect(cubit.state.step, ImportStep.moment);
    expect(cubit.state.moment, isNull);
    expect(cubit.state.chosen['gitea']!.createdAt.day, 1);
    expect(cubit.state.chosen['nextcloud']!.createdAt.day, 2);
    expect(cubit.state.isOtherDate(cubit.state.chosen['gitea']!), isTrue);
    expect(cubit.state.isOtherDate(cubit.state.chosen['nextcloud']!), isFalse);
  });

  test('one moment brings only what was backed up then', () async {
    await open();
    cubit.chooseMoment(cubit.state.source!.moments.first);
    expect(cubit.state.chosen.keys, [settingsServiceId, 'nextcloud']);
  });

  test('the whole way with the same address', () async {
    await open();
    await cubit.confirmMoment();
    expect(cubit.state.createdUsers, ['bob']);
    cubit.next();
    expect(cubit.state.step, ImportStep.target);
    cubit
      ..chooseTarget(ImportTarget.later)
      ..next();
    expect(cubit.state.step, ImportStep.review);
    await cubit.start();
    expect(cubit.state.step, ImportStep.progress);
    final plan = gateway.plans.single;
    expect(plan.settingsSnapshotId, startsWith(settingsServiceId));
    expect(plan.serviceSnapshotIds, hasLength(2));
    expect(plan.usernames, ['bob']);
    expect(plan.useBackupTor, isFalse);
    expect(plan.continueInSameStorage, isFalse);
    // there is no storage to back up to yet
    expect(plan.dailyBackups, isFalse);
  });

  test('another address has to be chosen, or the settings unticked', () async {
    gateway.previewAnswer = otherAddressPreview;
    await open();
    await cubit.confirmMoment();
    expect(cubit.state.canContinue, isFalse);

    cubit.confirmAddress(isConfirmed: true);
    expect(cubit.state.canContinue, isFalse, reason: 'Tor is still open');
    cubit.chooseTor(useBackup: true);
    expect(cubit.state.canContinue, isTrue);
    expect(cubit.state.plan.useBackupTor, isTrue);

    cubit.tick(settingsServiceId, isTicked: false);
    expect(cubit.state.canContinue, isTrue);
    expect(cubit.state.plan.settingsSnapshotId, isNull);
    expect(cubit.state.plan.useBackupTor, isFalse);
  });

  test('another backup of the settings asks for the address again', () async {
    gateway.previewAnswer = otherAddressPreview;
    await open();
    await cubit.confirmMoment();
    cubit
      ..confirmAddress(isConfirmed: true)
      ..chooseTor(useBackup: false);
    await cubit.chooseSnapshot(cubit.state.source!.of(settingsServiceId).last);
    expect(cubit.state.canContinue, isFalse);
  });

  test('settings with an unreadable address cannot be restored', () async {
    gateway.previewAnswer = null;
    await open();
    await cubit.confirmMoment();
    expect(cubit.state.previewFailed, isTrue);
    expect(cubit.state.canContinue, isFalse);
    cubit.tick(settingsServiceId, isTicked: false);
    expect(cubit.state.canContinue, isTrue);
  });

  test('a service with a problem is not in the plan', () async {
    final nextcloud = aSource().newestPerService['nextcloud']!;
    gateway.previewAnswer = ImportPreview(
      domain: 'old.example',
      torEnabled: false,
      isSameDomain: true,
      isSameTor: true,
      users: sameAddressPreview.users,
      problems: {nextcloud.id: ImportProblem.tooOld},
    );
    await open();
    await cubit.confirmMoment();
    expect(cubit.state.restoredServices.single.serviceId, 'gitea');
    expect(cubit.state.createdUsers, isEmpty);
  });

  test('a person whose account is unticked is named', () async {
    await open();
    await cubit.confirmMoment();
    cubit.tickUser('bob', isTicked: false);
    expect(cubit.state.usersLeftOut, ['bob']);
    expect(cubit.state.createdUsers, isEmpty);
  });

  test('a storage in use needs the confirmation', () async {
    gateway.source = aSource(isInUse: true);
    await open();
    await cubit.confirmMoment();
    cubit.next();
    expect(cubit.state.target, ImportTarget.same);
    expect(cubit.state.canContinue, isFalse);
    cubit.confirmOldServerIsOff(isOff: true);
    expect(cubit.state.canContinue, isTrue);
  });

  test('a key for the whole account never stays on the server', () async {
    gateway
      ..saved = {}
      ..access = const BackblazeAccess(
        keyId: 'master',
        applicationKey: 'master',
        storages: [(id: '1', name: 'one'), (id: '2', name: 'two')],
        isForWholeAccount: true,
      );
    cubit = BackupImportCubit(gateway: gateway, hasOwnStorage: false);
    addTearDown(cubit.close);
    await cubit.load();
    expect(cubit.state.step, ImportStep.key);
    await cubit.submitKey('master', 'master');
    expect(cubit.state.step, ImportStep.storage);
    cubit.chooseStorage((id: '2', name: 'two'));
    await cubit.submitEncryptionKey(' secret ');
    expect(gateway.connected.single.encryptionKey, 'secret');
    expect(gateway.connected.single.bucketId, '2');

    await cubit.confirmMoment();
    cubit
      ..next()
      ..next();
    await cubit.start();
    expect(gateway.connected.last.applicationKey, 'limited');
    expect(gateway.plans.single.continueInSameStorage, isTrue);
    expect(gateway.kept, isEmpty);

    await cubit.observeJobs([
      aBackupJob(uid: 'restore', status: JobStatusEnum.finished),
    ]);
    expect(gateway.kept.single.applicationKey, 'limited');
  });

  test('own storage stays unless the user chooses otherwise', () async {
    await open(hasOwnStorage: true);
    expect(cubit.state.target, ImportTarget.own);
    expect(cubit.state.plan.continueInSameStorage, isFalse);
    expect(cubit.state.plan.dailyBackups, isTrue);
  });

  test('wrong keys say which one is wrong', () async {
    gateway.connectCode = 403;
    await open();
    expect(cubit.state.error, 'backup_import.wrong_encryption_key');
    expect(cubit.state.step, ImportStep.source);
    await cubit.submitKey('a', 'b');
    expect(cubit.state.error, 'initializing.backblaze_bad_key_error');
  });

  test('only one service: nothing else changes', () async {
    await open(serviceId: 'nextcloud');
    expect(cubit.state.chosen.keys, ['nextcloud']);
    await cubit.confirmMoment();
    expect(gateway.previews.last.first, startsWith(settingsServiceId));
    cubit.next();
    expect(cubit.state.step, ImportStep.review);
    final plan = cubit.state.plan;
    expect(plan.settingsSnapshotId, isNull);
    expect(plan.serviceSnapshotIds, hasLength(1));
    expect(plan.continueInSameStorage, isFalse);
    expect(plan.dailyBackups, isFalse);
  });

  test('a failed restore can be tried again with the same choices', () async {
    await open();
    await cubit.confirmMoment();
    cubit
      ..next()
      ..next();
    await cubit.start();
    await cubit.observeJobs([
      aBackupJob(uid: 'other', status: JobStatusEnum.finished),
      aBackupJob(uid: 'restore', status: JobStatusEnum.error),
    ]);
    expect(cubit.state.job!.status, JobStatusEnum.error);
    expect(gateway.kept, isEmpty);
    cubit.tryAgain();
    await cubit.start();
    expect(gateway.plans, hasLength(2));
    expect(gateway.plans.first, gateway.plans.last);
  });

  test('leaving before the start disconnects, after it does not', () async {
    await open();
    await cubit.cancel();
    expect(gateway.disconnects, 1);
    await cubit.confirmMoment();
    cubit
      ..next()
      ..next();
    await cubit.start();
    await cubit.cancel();
    expect(gateway.disconnects, 1);
  });

  test('back goes through the same pages', () async {
    await open();
    await cubit.confirmMoment();
    cubit.next();
    expect(cubit.back(), isTrue);
    expect(cubit.state.step, ImportStep.select);
    cubit
      ..back()
      ..back();
    expect(cubit.state.step, ImportStep.source);
    expect(cubit.back(), isFalse);
  });

  test('the saved text opens a storage, other text does not', () {
    final bucket = aBackblazeBucket();
    final copy = SavedBackupAccess.decode(SavedBackupAccess.encode(bucket))!;
    expect(copy.encryptionKey, bucket.encryptionKey);
    expect(copy.applicationKey, bucket.applicationKey);
    expect(copy.bucketId, bucket.bucketId);
    for (final text in ['', 'key', '{}', '[1]', '{"selfprivacyBackup": 1}']) {
      expect(SavedBackupAccess.decode(text), isNull, reason: text);
    }
  });

  test('space: what a service takes now counts as free', () {
    int missing(final int free) => missingSpace(
      snapshots: aSource().newestPerService.values,
      current: (final id) =>
          (used: id == 'nextcloud' ? 1000 : 0, volume: 'sda1'),
      freeOn: (_) => free,
    );
    expect(missing(4000), 0);
    expect(missing(3999), 1);
  });
}
