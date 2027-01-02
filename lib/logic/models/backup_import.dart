import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:selfprivacy/logic/api_maps/graphql_maps/schema/backup_import.graphql.dart';
import 'package:selfprivacy/logic/api_maps/graphql_maps/schema/schema.graphql.dart';
import 'package:selfprivacy/logic/models/hive/backblaze_bucket.dart';

/// This fork: restoring from another server's backup.

/// The id under which the API backs up the server's own settings.
const settingsServiceId = 'selfprivacy-api';

class ImportSnapshot extends Equatable {
  const ImportSnapshot({
    required this.id,
    required this.serviceId,
    required this.serviceName,
    required this.createdAt,
    this.isKnownService = true,
    this.isAutomatic = true,
    this.size,
  });

  ImportSnapshot.fromGraphQL(
    final Fragment$importSourceFields$snapshots snapshot,
  ) : this(
        id: snapshot.id,
        serviceId: snapshot.serviceId,
        serviceName: snapshot.serviceName,
        createdAt: snapshot.createdAt,
        isKnownService: snapshot.isKnownService,
        isAutomatic: snapshot.reason == Enum$BackupReason.AUTO,
        size: snapshot.size?.round(),
      );

  final String id;
  final String serviceId;
  final String serviceName;
  final DateTime createdAt;
  final bool isKnownService;
  final bool isAutomatic;
  final int? size;

  bool get isSettings => serviceId == settingsServiceId;

  @override
  List<Object?> get props => [id, serviceId, createdAt];
}

/// Everything that was backed up around one backup of the settings.
class ImportMoment extends Equatable {
  const ImportMoment({required this.settings, required this.services});

  final ImportSnapshot settings;

  /// By service id, the settings not included.
  final Map<String, ImportSnapshot> services;

  DateTime get time => settings.createdAt;

  @override
  List<Object?> get props => [settings, services];
}

class ImportSource extends Equatable {
  ImportSource({
    required this.locationName,
    required final List<ImportSnapshot> snapshots,
    this.isInUse = false,
    this.lastAutomaticBackup,
  }) : snapshots = List.unmodifiable(
         List<ImportSnapshot>.of(snapshots)
           ..sort((final a, final b) => b.createdAt.compareTo(a.createdAt)),
       );

  ImportSource.fromGraphQL(final Fragment$importSourceFields source)
    : this(
        locationName: source.locationName,
        isInUse: source.isInUse,
        lastAutomaticBackup: source.lastAutomaticBackup,
        snapshots: [
          for (final snapshot in source.snapshots)
            ImportSnapshot.fromGraphQL(snapshot),
        ],
      );

  /// A backup of a large service takes hours; further away than this, it is not from the same round.
  static const _sameRound = Duration(hours: 12);

  final String locationName;
  final bool isInUse;
  final DateTime? lastAutomaticBackup;

  /// Newest first.
  final List<ImportSnapshot> snapshots;

  List<ImportSnapshot> of(final String serviceId) => [
    for (final snapshot in snapshots)
      if (snapshot.serviceId == serviceId) snapshot,
  ];

  /// The newest snapshot of each service this server knows, the settings not included.
  Map<String, ImportSnapshot> get newestPerService {
    final result = <String, ImportSnapshot>{};
    for (final snapshot in snapshots) {
      if (!snapshot.isSettings && snapshot.isKnownService) {
        result.putIfAbsent(snapshot.serviceId, () => snapshot);
      }
    }
    return result;
  }

  /// Newest first. Each service snapshot belongs to the settings snapshot that is nearest in time.
  List<ImportMoment> get moments {
    final settings = of(settingsServiceId);
    final services = {
      for (final snapshot in settings) snapshot.id: <String, ImportSnapshot>{},
    };
    for (final snapshot in snapshots) {
      if (snapshot.isSettings || !snapshot.isKnownService || settings.isEmpty) {
        continue;
      }
      Duration distance(final ImportSnapshot other) =>
          other.createdAt.difference(snapshot.createdAt).abs();
      final nearest = settings.reduce(
        (final a, final b) => distance(b) < distance(a) ? b : a,
      );
      if (distance(nearest) <= _sameRound) {
        services[nearest.id]!.putIfAbsent(snapshot.serviceId, () => snapshot);
      }
    }
    return [
      for (final snapshot in settings)
        ImportMoment(settings: snapshot, services: services[snapshot.id]!),
    ];
  }

  /// Services whose newest backup is older than the newest round.
  List<ImportSnapshot> get behind {
    final latest = moments.firstOrNull;
    if (latest == null) {
      return const [];
    }
    return [
      for (final snapshot in newestPerService.values)
        if (!latest.services.containsKey(snapshot.serviceId)) snapshot,
    ];
  }

  @override
  List<Object?> get props => [
    locationName,
    isInUse,
    lastAutomaticBackup,
    snapshots,
  ];
}

class ImportUser extends Equatable {
  const ImportUser({
    required this.username,
    required this.foundIn,
    required this.existsHere,
  });

  final String username;
  final List<String> foundIn;
  final bool existsHere;

  @override
  List<Object?> get props => [username, foundIn, existsHere];
}

enum ImportProblem {
  boundToDomain,
  tooOld,
  tooNew,
  unknown;

  factory ImportProblem.parse(final String value) => switch (value) {
    'BOUND_TO_DOMAIN' => boundToDomain,
    'TOO_OLD' => tooOld,
    'TOO_NEW' => tooNew,
    _ => unknown,
  };

  String get translationKey => switch (this) {
    boundToDomain => 'backup_import.problem_bound_to_domain',
    tooOld => 'backup_import.problem_too_old',
    tooNew => 'backup_import.problem_too_new',
    unknown => 'backup_import.problem_unknown',
  };
}

class ImportPreview extends Equatable {
  const ImportPreview({
    required this.domain,
    required this.torEnabled,
    required this.isSameDomain,
    required this.isSameTor,
    this.users = const [],
    this.unreadableServices = const [],
    this.problems = const {},
  });

  ImportPreview.fromGraphQL(final Query$ImportPreview$backup$importPreview data)
    : this(
        domain: data.domain,
        torEnabled: data.torEnabled,
        isSameDomain: data.isSameDomain,
        isSameTor: data.isSameTor,
        users: [
          for (final user in data.users)
            ImportUser(
              username: user.username,
              foundIn: user.foundIn,
              existsHere: user.existsHere,
            ),
        ],
        unreadableServices: data.unreadableServices,
        problems: {
          for (final problem in data.problems)
            problem.snapshotId: ImportProblem.parse(problem.problem),
        },
      );

  final String? domain;
  final bool torEnabled;
  final bool isSameDomain;
  final bool isSameTor;
  final List<ImportUser> users;
  final List<String> unreadableServices;

  /// By snapshot id.
  final Map<String, ImportProblem> problems;

  bool get isSameAddress => isSameDomain && isSameTor;

  @override
  List<Object?> get props => [
    domain,
    torEnabled,
    isSameDomain,
    isSameTor,
    users,
    unreadableServices,
    problems,
  ];
}

class ImportPlan extends Equatable {
  const ImportPlan({
    required this.settingsSnapshotId,
    required this.serviceSnapshotIds,
    required this.usernames,
    required this.useBackupTor,
    required this.continueInSameStorage,
    required this.dailyBackups,
  });

  final String? settingsSnapshotId;
  final List<String> serviceSnapshotIds;
  final List<String> usernames;
  final bool useBackupTor;
  final bool continueInSameStorage;
  final bool dailyBackups;

  @override
  List<Object?> get props => [
    settingsSnapshotId,
    serviceSnapshotIds,
    usernames,
    useBackupTor,
    continueInSameStorage,
    dailyBackups,
  ];
}

/// What a user has to keep to open a backup on another server: one text, for a password manager.
class SavedBackupAccess {
  const SavedBackupAccess._();

  static String encode(final BackblazeBucket bucket) =>
      const JsonEncoder.withIndent('  ').convert({
        'selfprivacyBackup': 1,
        'storageName': bucket.bucketName,
        'storageId': bucket.bucketId,
        'keyId': bucket.applicationKeyId,
        'applicationKey': bucket.applicationKey,
        'encryptionKey': bucket.encryptionKey,
      });

  /// Null: this is not such a text.
  static BackblazeBucket? decode(final String text) {
    try {
      final data = jsonDecode(text.trim());
      if (data is! Map<String, dynamic> || data['selfprivacyBackup'] != 1) {
        return null;
      }
      return BackblazeBucket(
        bucketName: data['storageName'] as String,
        bucketId: data['storageId'] as String,
        applicationKeyId: data['keyId'] as String,
        applicationKey: data['applicationKey'] as String,
        encryptionKey: data['encryptionKey'] as String,
      );
    } catch (_) {
      return null;
    }
  }
}

/// Bytes that are missing on the fullest disk, or 0. What a service takes now is free by the time its backup is written.
int missingSpace({
  required final Iterable<ImportSnapshot> snapshots,
  required final ({int used, String? volume})? Function(String serviceId)
  current,
  required final int? Function(String volume) freeOn,
}) {
  final needed = <String, int>{};
  for (final snapshot in snapshots) {
    final now = current(snapshot.serviceId);
    final volume = now?.volume;
    if (now != null && volume != null) {
      needed.update(
        volume,
        (final sum) => sum + (snapshot.size ?? 0) - now.used,
        ifAbsent: () => (snapshot.size ?? 0) - now.used,
      );
    }
  }
  return needed.entries.fold(0, (final worst, final entry) {
    final free = freeOn(entry.key);
    final missing = free == null ? 0 : entry.value - free;
    return missing > worst ? missing : worst;
  });
}
