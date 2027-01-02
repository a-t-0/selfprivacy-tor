part of 'backup_import_cubit.dart';

enum ImportStep {
  source,
  key,
  storage,
  encryptionKey,
  moment,
  select,
  target,
  review,
  progress,
}

/// Where the server backs up after the restore.
enum ImportTarget { own, same, later }

class BackupImportState extends Equatable {
  const BackupImportState({
    required this.hasOwnStorage,
    required this.target,
    this.serviceId,
    this.step = ImportStep.source,
    this.isSupported,
    this.isBusy = false,
    this.error,
    this.savedStorages = const {},
    this.access,
    this.storage,
    this.bucket,
    this.isForWholeAccount = false,
    this.source,
    this.moment,
    this.chosen = const {},
    this.ticked = const {},
    this.untickedUsers = const {},
    this.preview,
    this.isReadingPreview = false,
    this.previewFailed = false,
    this.addressConfirmed = false,
    this.useBackupTor,
    this.dailyBackups = true,
    this.oldServerIsOff = false,
    this.job,
  });

  /// Set: only this service comes back, and nothing else on the server changes.
  final String? serviceId;
  final bool hasOwnStorage;
  final ImportStep step;

  /// Null: not known yet.
  final bool? isSupported;
  final bool isBusy;

  /// A translation key.
  final String? error;
  final Map<String, BackblazeBucket> savedStorages;
  final BackblazeAccess? access;
  final BackblazeStorage? storage;
  final BackblazeBucket? bucket;
  final bool isForWholeAccount;
  final ImportSource? source;

  /// Null: a date per service.
  final ImportMoment? moment;

  /// By service id, the settings included.
  final Map<String, ImportSnapshot> chosen;
  final Set<String> ticked;
  final Set<String> untickedUsers;
  final ImportPreview? preview;
  final bool isReadingPreview;
  final bool previewFailed;
  final bool addressConfirmed;

  /// Null: not chosen yet.
  final bool? useBackupTor;
  final bool dailyBackups;
  final ImportTarget target;
  final bool oldServerIsOff;
  final ServerJob? job;

  bool get isOneService => serviceId != null;

  bool get restoresSettings => ticked.contains(settingsServiceId);

  ImportSnapshot? get settings => chosen[settingsServiceId];

  /// For one service: the settings backed up nearest to it, only to read the address.
  ImportSnapshot? get settingsForPreview {
    if (settings != null || chosen.isEmpty) {
      return settings;
    }
    final time = chosen.values.first.createdAt;
    final all = source?.of(settingsServiceId) ?? const <ImportSnapshot>[];
    return all.isEmpty
        ? null
        : all.reduce(
            (final a, final b) =>
                b.createdAt.difference(time).abs() <
                    a.createdAt.difference(time).abs()
                ? b
                : a,
          );
  }

  List<ImportSnapshot> get services => [
    for (final snapshot in chosen.values)
      if (!snapshot.isSettings) snapshot,
  ];

  ImportProblem? problemOf(final ImportSnapshot snapshot) =>
      preview?.problems[snapshot.id];

  /// Ticked, and possible on this server.
  List<ImportSnapshot> get restoredServices => [
    for (final snapshot in services)
      if (ticked.contains(snapshot.serviceId) && problemOf(snapshot) == null)
        snapshot,
  ];

  /// A backup from another day than most: shown in orange.
  bool isOtherDate(final ImportSnapshot snapshot) {
    final counts = <DateTime, int>{};
    DateTime day(final ImportSnapshot value) {
      final local = value.createdAt.toLocal();
      return DateTime(local.year, local.month, local.day);
    }

    for (final value in chosen.values) {
      counts.update(day(value), (final n) => n + 1, ifAbsent: () => 1);
    }
    final most = counts.values.fold(0, (final a, final b) => a > b ? a : b);
    return counts.length > 1 && counts[day(snapshot)]! < most;
  }

  /// People with data in a service that comes back.
  List<ImportUser> get users {
    final restored = {
      for (final snapshot in restoredServices) snapshot.serviceId,
    };
    return [
      for (final user in preview?.users ?? const <ImportUser>[])
        if (user.foundIn.any(restored.contains)) user,
    ];
  }

  List<ImportUser> get newUsers => [
    for (final user in users)
      if (!user.existsHere) user,
  ];

  List<String> get createdUsers => [
    for (final user in newUsers)
      if (!untickedUsers.contains(user.username)) user.username,
  ];

  /// They have files, but would have no account.
  List<String> get usersLeftOut => [
    for (final user in newUsers)
      if (untickedUsers.contains(user.username)) user.username,
  ];

  bool get needsAddressChoice =>
      restoresSettings &&
      preview != null &&
      ((!preview!.isSameDomain && !addressConfirmed) ||
          (!preview!.isSameTor && useBackupTor == null));

  bool get needsOldServerOff =>
      target == ImportTarget.same &&
      (source?.isInUse ?? false) &&
      !oldServerIsOff;

  bool get canContinue => switch (step) {
    ImportStep.moment => chosen.isNotEmpty,
    ImportStep.select =>
      !isReadingPreview &&
          !needsAddressChoice &&
          // without its address, the settings could lock the user out
          !(restoresSettings && previewFailed) &&
          (restoresSettings || restoredServices.isNotEmpty),
    ImportStep.target => !needsOldServerOff,
    _ => false,
  };

  List<ImportStep> get laterSteps => [
    ImportStep.moment,
    ImportStep.select,
    if (!isOneService) ImportStep.target,
    ImportStep.review,
  ];

  ImportStep? get previousStep {
    final first = savedStorages.isEmpty ? null : ImportStep.source;
    return switch (step) {
      ImportStep.source || ImportStep.progress => null,
      ImportStep.key => first,
      ImportStep.storage => ImportStep.key,
      ImportStep.encryptionKey =>
        (access?.storages.length ?? 0) > 1
            ? ImportStep.storage
            : ImportStep.key,
      ImportStep.moment =>
        access == null ? (first ?? ImportStep.key) : ImportStep.encryptionKey,
      _ => laterSteps[laterSteps.indexOf(step) - 1],
    };
  }

  ImportPlan get plan => ImportPlan(
    settingsSnapshotId: restoresSettings ? settings?.id : null,
    serviceSnapshotIds: [for (final snapshot in restoredServices) snapshot.id],
    usernames: createdUsers,
    useBackupTor: restoresSettings && (useBackupTor ?? false),
    continueInSameStorage: !isOneService && target == ImportTarget.same,
    dailyBackups: !isOneService && target != ImportTarget.later && dailyBackups,
  );

  BackupImportState copyWith({
    final ImportStep? step,
    final bool? Function()? isSupported,
    final bool? isBusy,
    final String? Function()? error,
    final Map<String, BackblazeBucket>? savedStorages,
    final BackblazeAccess? Function()? access,
    final BackblazeStorage? Function()? storage,
    final BackblazeBucket? Function()? bucket,
    final bool? isForWholeAccount,
    final ImportSource? Function()? source,
    final ImportMoment? Function()? moment,
    final Map<String, ImportSnapshot>? chosen,
    final Set<String>? ticked,
    final Set<String>? untickedUsers,
    final ImportPreview? Function()? preview,
    final bool? isReadingPreview,
    final bool? previewFailed,
    final bool? addressConfirmed,
    final bool? Function()? useBackupTor,
    final bool? dailyBackups,
    final ImportTarget? target,
    final bool? oldServerIsOff,
    final ServerJob? Function()? job,
  }) => BackupImportState(
    serviceId: serviceId,
    hasOwnStorage: hasOwnStorage,
    step: step ?? this.step,
    isSupported: isSupported == null ? this.isSupported : isSupported(),
    isBusy: isBusy ?? this.isBusy,
    error: error == null ? this.error : error(),
    savedStorages: savedStorages ?? this.savedStorages,
    access: access == null ? this.access : access(),
    storage: storage == null ? this.storage : storage(),
    bucket: bucket == null ? this.bucket : bucket(),
    isForWholeAccount: isForWholeAccount ?? this.isForWholeAccount,
    source: source == null ? this.source : source(),
    moment: moment == null ? this.moment : moment(),
    chosen: chosen ?? this.chosen,
    ticked: ticked ?? this.ticked,
    untickedUsers: untickedUsers ?? this.untickedUsers,
    preview: preview == null ? this.preview : preview(),
    isReadingPreview: isReadingPreview ?? this.isReadingPreview,
    previewFailed: previewFailed ?? this.previewFailed,
    addressConfirmed: addressConfirmed ?? this.addressConfirmed,
    useBackupTor: useBackupTor == null ? this.useBackupTor : useBackupTor(),
    dailyBackups: dailyBackups ?? this.dailyBackups,
    target: target ?? this.target,
    oldServerIsOff: oldServerIsOff ?? this.oldServerIsOff,
    job: job == null ? this.job : job(),
  );

  @override
  List<Object?> get props => [
    serviceId,
    hasOwnStorage,
    step,
    isSupported,
    isBusy,
    error,
    savedStorages,
    access,
    storage,
    bucket,
    isForWholeAccount,
    source,
    moment,
    chosen,
    ticked,
    untickedUsers,
    preview,
    isReadingPreview,
    previewFailed,
    addressConfirmed,
    useBackupTor,
    dailyBackups,
    target,
    oldServerIsOff,
    job,
  ];
}
