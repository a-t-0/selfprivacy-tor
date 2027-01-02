import 'package:selfprivacy/logic/api_maps/graphql_maps/server_api/server_mutation_result.dart';
import 'package:selfprivacy/logic/connection/repositories/backups_repository.dart';
import 'package:selfprivacy/logic/models/backup.dart';
import 'package:selfprivacy/logic/models/hive/backblaze_bucket.dart';
import 'package:selfprivacy/logic/models/hive/backups_credential.dart';
import 'package:selfprivacy/logic/models/initialize_repository_input.dart';
import 'package:selfprivacy/logic/operations/operation_execution.dart';
import 'package:selfprivacy/logic/operations/operation_queue.dart';
import 'package:selfprivacy/logic/providers/backups_providers/backups_provider.dart';

enum BackupStorageFailure implements Exception {
  missingEncryptionKey,
  insufficientPermissions,
  createStorage,
  createApplicationKey,
}

class InitializeBackupsOperation {
  InitializeBackupsOperation({
    required this.repository,
    required this.provider,
    required this.bucketName,
    required this.existingBucket,
    required this.saveBucket,
  });

  final BackupsRepository repository;
  final BackupsProvider? provider;
  final String bucketName;
  final BackblazeBucket? existingBucket;
  final Future<void> Function(BackblazeBucket) saveBucket;

  void _requireAttached() {
    if (!repository.commands.isAttached) {
      throw const OperationNotSent();
    }
  }

  Future<T> _step<T>(
    final String id,
    final String titleKey,
    final Future<T> Function() action, {
    final bool Function(T)? isSuccessful,
  }) async {
    void record(final OperationStatus status) => OperationExecution.current
        ?.recordStep(OperationStep(id: id, titleKey: titleKey, status: status));
    record(OperationStatus.running);
    try {
      final result = await action();
      record(
        (isSuccessful?.call(result) ?? true)
            ? OperationStatus.succeeded
            : OperationStatus.failed,
      );
      return result;
    } on OperationNotSent {
      record(OperationStatus.notSent);
      rethrow;
    } catch (_) {
      record(OperationStatus.unknown);
      rethrow;
    }
  }

  Future<ServerMutationResult<BackupConfiguration>> run() async {
    final bucket = await _prepare();
    _requireAttached();
    await _step(
      'persist',
      'operations.steps.save_backup_credentials',
      () => saveBucket(bucket),
    );
    _requireAttached();
    OperationExecution.current?.recordStep(
      const OperationStep(
        id: 'configure',
        titleKey: 'operations.steps.configure_backups',
        status: OperationStatus.running,
      ),
    );
    final result = await repository.initializeRepository(
      InitializeRepositoryInput(
        provider: BackupsProviderType.backblaze,
        locationId: bucket.bucketId,
        locationName: bucket.bucketName,
        login: bucket.applicationKeyId,
        password: bucket.applicationKey,
      ),
    );
    OperationExecution.current?.recordStep(
      OperationStep.fromMutation(
        id: 'configure',
        titleKey: 'operations.steps.configure_backups',
        result: result,
      ),
    );
    return _switchOnDailyBackups(result);
  }

  /// This fork: storage without a schedule is never used. A schedule the user already has stays.
  Future<ServerMutationResult<BackupConfiguration>> _switchOnDailyBackups(
    final ServerMutationResult<BackupConfiguration> result,
  ) async {
    final config = result.payload.value;
    if (result.outcome != ServerMutationOutcome.confirmed ||
        config == null ||
        !config.isInitialized ||
        (config.autobackupPeriod?.inMinutes ?? 0) != 0 ||
        !repository.commands.isAttached) {
      return result;
    }
    final quotas = await repository.setAutobackupQuotas(
      const AutobackupQuotas(
        last: 3,
        daily: 7,
        weekly: 4,
        monthly: 12,
        yearly: 2,
      ),
    );
    final period = await repository.setAutobackupPeriod(
      period: const Duration(days: 1).inMinutes,
    );
    return [period, quotas, result].firstWhere(
      (final change) =>
          change.outcome == ServerMutationOutcome.confirmed &&
          change.payload.value != null,
    );
  }

  Future<BackblazeBucket> _prepare() async {
    _requireAttached();
    final encryptionKey = repository.configValue.data?.encryptionKey;
    if (encryptionKey == null || encryptionKey.isEmpty) {
      OperationExecution.current?.recordCompletion(succeeded: false);
      throw BackupStorageFailure.missingEncryptionKey;
    }
    if (existingBucket case final bucket?) {
      return bucket;
    }
    final provider = this.provider;
    if (provider == null) {
      throw const OperationNotSent();
    }
    final storage = await _step(
      'storage',
      'operations.steps.create_backup_storage',
      () => provider.createStorage(bucketName),
      isSuccessful: (final result) => result.success && result.data.isNotEmpty,
    );
    final created = storage.success && storage.data.isNotEmpty;
    OperationExecution.current?.recordCompletion(succeeded: created);
    _requireAttached();
    if (!created) {
      if (storage is InsufficientPermissions<String>) {
        throw BackupStorageFailure.insufficientPermissions;
      }
      throw BackupStorageFailure.createStorage;
    }
    final key = await _step(
      'credentials',
      'operations.steps.create_backup_credentials',
      () => provider.createApplicationKey(storage.data),
      isSuccessful: (final result) =>
          result.success &&
          (result.data?.applicationKey.isNotEmpty ?? false) &&
          (result.data?.applicationKeyId.isNotEmpty ?? false),
    );
    final credential = key.data;
    final usable =
        key.success &&
        credential != null &&
        credential.applicationKey.isNotEmpty &&
        credential.applicationKeyId.isNotEmpty;
    OperationExecution.current?.recordCompletion(succeeded: usable);
    _requireAttached();
    if (!usable) {
      throw BackupStorageFailure.createApplicationKey;
    }
    final bucket = BackblazeBucket(
      bucketId: storage.data,
      bucketName: bucketName,
      applicationKey: credential.applicationKey,
      applicationKeyId: credential.applicationKeyId,
      encryptionKey: encryptionKey,
    );
    return bucket;
  }
}
