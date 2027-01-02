import 'package:selfprivacy/logic/api_maps/graphql_maps/server_api/server_mutation_result.dart';
import 'package:selfprivacy/logic/cubit/backup_import/backup_import_cubit.dart';
import 'package:selfprivacy/logic/models/backup_import.dart';
import 'package:selfprivacy/logic/models/hive/backblaze_bucket.dart';
import 'package:selfprivacy/logic/models/json/server_job.dart';

import 'backup_fixtures.dart';

ImportSnapshot aSnapshot(
  final String serviceId,
  final DateTime time, {
  final int? size,
}) => ImportSnapshot(
  id: '$serviceId-${time.toIso8601String()}',
  serviceId: serviceId,
  serviceName: serviceId == settingsServiceId
      ? 'SelfPrivacy API'
      : '${serviceId[0].toUpperCase()}${serviceId.substring(1)}',
  createdAt: time,
  size: size,
);

/// Two nights; Gitea is missing in the last one.
ImportSource aSource({final bool isInUse = false}) => ImportSource(
  locationName: 'old-storage',
  isInUse: isInUse,
  lastAutomaticBackup: DateTime.utc(2027, 1, 2, 3),
  snapshots: [
    aSnapshot(settingsServiceId, DateTime.utc(2027, 1, 2, 3)),
    aSnapshot('nextcloud', DateTime.utc(2027, 1, 2, 3, 10), size: 4000),
    aSnapshot(settingsServiceId, DateTime.utc(2027, 1, 1, 3)),
    aSnapshot('nextcloud', DateTime.utc(2027, 1, 1, 3, 10), size: 3000),
    aSnapshot('gitea', DateTime.utc(2027, 1, 1, 3, 20), size: 1000),
  ],
);

const sameAddressPreview = ImportPreview(
  domain: 'old.example',
  torEnabled: false,
  isSameDomain: true,
  isSameTor: true,
  users: [
    ImportUser(username: 'alice', foundIn: ['nextcloud'], existsHere: true),
    ImportUser(username: 'bob', foundIn: ['nextcloud'], existsHere: false),
  ],
);

const otherAddressPreview = ImportPreview(
  domain: 'old.example',
  torEnabled: true,
  isSameDomain: false,
  isSameTor: false,
);

class FakeImportGateway implements BackupImportGateway {
  bool supported = true;
  Map<String, BackblazeBucket> saved = {'old.example': aBackblazeBucket()};
  ImportSource source = aSource();
  ImportPreview? previewAnswer = sameAddressPreview;
  BackblazeAccess? access;
  int? connectCode;

  final connected = <BackblazeBucket>[];
  final previews = <List<String>>[];
  final plans = <ImportPlan>[];
  final kept = <BackblazeBucket>[];
  int disconnects = 0;

  @override
  Future<bool> isSupported() async => supported;

  @override
  Map<String, BackblazeBucket> savedStorages() => saved;

  @override
  Future<BackblazeAccess?> openKey(
    final String keyId,
    final String applicationKey,
  ) async => access;

  @override
  Future<BackblazeBucket> limitKey(final BackblazeBucket bucket) async =>
      bucket.copyWith(applicationKeyId: 'limited', applicationKey: 'limited');

  @override
  Future<ServerMutationResult<ImportSource>> connect(
    final BackblazeBucket bucket,
  ) async {
    connected.add(bucket);
    return connectCode == null
        ? ServerMutationResult(
            outcome: ServerMutationOutcome.confirmed,
            payload: ServerMutationPayload.available(source),
          )
        : ServerMutationResult(
            outcome: ServerMutationOutcome.rejected,
            payload: const ServerMutationPayload.notExpected(),
            code: connectCode,
          );
  }

  @override
  Future<ImportPreview> preview(
    final String settingsSnapshotId,
    final List<String> serviceSnapshotIds,
  ) async {
    previews.add([settingsSnapshotId, ...serviceSnapshotIds]);
    return previewAnswer ?? (throw StateError('unreadable'));
  }

  @override
  Future<ServerMutationResult<ServerJob>> restore(final ImportPlan plan) async {
    plans.add(plan);
    return ServerMutationResult(
      outcome: ServerMutationOutcome.confirmed,
      payload: ServerMutationPayload.available(
        aBackupJob(uid: 'restore', status: JobStatusEnum.running),
      ),
    );
  }

  @override
  Future<void> keepStorage(final BackblazeBucket bucket) async =>
      kept.add(bucket);

  @override
  Future<void> disconnect() async => disconnects++;
}
