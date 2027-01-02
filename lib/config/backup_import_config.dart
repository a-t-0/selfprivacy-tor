import 'package:selfprivacy/logic/api_maps/graphql_maps/server_api/server_mutation_result.dart';
import 'package:selfprivacy/logic/api_maps/rest_maps/backblaze.dart';
import 'package:selfprivacy/logic/connection/server_connection.dart';
import 'package:selfprivacy/logic/cubit/backup_import/backup_import_cubit.dart';
import 'package:selfprivacy/logic/get_it/resources_model.dart';
import 'package:selfprivacy/logic/models/backup_import.dart';
import 'package:selfprivacy/logic/models/hive/backblaze_bucket.dart';
import 'package:selfprivacy/logic/models/hive/backups_credential.dart';
import 'package:selfprivacy/logic/models/json/server_job.dart';
import 'package:selfprivacy/logic/operations/operation_queue.dart';

/// This fork: restoring from another server's backup.
class ConnectionBackupImportGateway implements BackupImportGateway {
  ConnectionBackupImportGateway(
    this.connection, {
    required this.resources,
    final BackblazeApi Function(String keyId, String applicationKey)?
    createBackblazeApi,
  }) : _createBackblazeApi =
           createBackblazeApi ??
           ((final keyId, final applicationKey) =>
               BackblazeApi(tokenId: keyId, token: applicationKey));

  final ServerConnection connection;
  final ResourcesModel resources;
  final BackblazeApi Function(String keyId, String applicationKey)
  _createBackblazeApi;

  @override
  Future<bool> isSupported() => connection.read(
    (final connection) => connection.api.supportsBackupImport(),
  );

  @override
  Map<String, BackblazeBucket> savedStorages() => {
    for (final server in resources.servers)
      if (server.uuid != connection.serverId)
        if (resources.backblazeBucketFor(server.uuid) case final bucket?)
          if (bucket.applicationKey.isNotEmpty &&
              bucket.encryptionKey.isNotEmpty)
            server.domain.domainName: bucket,
  };

  @override
  Future<BackblazeAccess?> openKey(
    final String keyId,
    final String applicationKey,
  ) async {
    final api = _createBackblazeApi(keyId, applicationKey);
    final check = await api.isApiTokenValid(
      encodedBackblazeKey(keyId, applicationKey),
    );
    if (check.success && !check.data) {
      return null;
    }
    final auth = await api.getAuthorizationToken();
    final storages = await api.getBuckets(auth);
    if (!storages.success) {
      throw StateError('Backblaze did not list the storages.');
    }
    return BackblazeAccess(
      keyId: keyId,
      applicationKey: applicationKey,
      storages: storages.data,
      isForWholeAccount: auth.canConfigureBackups,
    );
  }

  @override
  Future<BackblazeBucket> limitKey(final BackblazeBucket bucket) async {
    final key = await _createBackblazeApi(
      bucket.applicationKeyId,
      bucket.applicationKey,
    ).createKey(bucket.bucketId);
    if (!key.success) {
      throw StateError('Backblaze did not make a limited key.');
    }
    return bucket.copyWith(
      applicationKeyId: key.data.applicationKeyId,
      applicationKey: key.data.applicationKey,
    );
  }

  @override
  Future<ServerMutationResult<ImportSource>> connect(
    final BackblazeBucket bucket,
  ) => connection.api.connectImportSource(bucket);

  @override
  Future<ImportPreview> preview(
    final String settingsSnapshotId,
    final List<String> serviceSnapshotIds,
  ) => connection.read(
    (final connection) => connection.api.getImportPreview(
      settingsSnapshotId: settingsSnapshotId,
      serviceSnapshotIds: serviceSnapshotIds,
    ),
  );

  @override
  Future<ServerMutationResult<ServerJob>> restore(final ImportPlan plan) async {
    final result = await connection.run(
      OperationKind.restoreBackup,
      (final owner) => owner.backups.restoreFromImportSource(
        plan,
        changed: owner.cache.stores,
      ),
    );
    return result ??
        ServerMutationResult<ServerJob>(
          outcome: ServerMutationOutcome.rejected,
          payload: const ServerMutationPayload.notExpected(),
        );
  }

  @override
  Future<void> keepStorage(final BackblazeBucket bucket) =>
      resources.setBackblazeBucket(connection.serverId, bucket);

  @override
  Future<void> disconnect() => connection.api.disconnectImportSource();
}
