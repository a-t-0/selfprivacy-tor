part of 'server_api.dart';

/// This fork: restoring from another server's backup (lib/logic/models/backup_import.dart).
mixin BackupImportApi on GraphQLApiMap {
  /// False: this server's API cannot do it yet.
  Future<bool> supportsBackupImport() async {
    final client = await getClient();
    final response = await client.query$ImportSource();
    final errors = response.exception?.graphqlErrors ?? const <GraphQLError>[];
    if (errors.any(
      (final error) => error.message.contains('Cannot query field'),
    )) {
      return false;
    }
    requireServerApiData(response);
    return true;
  }

  Future<ServerMutationResult<ImportSource>> connectImportSource(
    final BackblazeBucket bucket,
  ) async {
    final client = await getClient();
    final response = await client.mutate$ConnectImportSource(
      Options$Mutation$ConnectImportSource(
        variables: Variables$Mutation$ConnectImportSource(
          repository: Input$InitializeRepositoryInput(
            provider: Enum$BackupProvider.BACKBLAZE,
            locationId: bucket.bucketId,
            locationName: bucket.bucketName,
            login: bucket.applicationKeyId,
            password: bucket.applicationKey,
            localSecret: bucket.encryptionKey,
          ),
        ),
        context: sensitiveGraphQLContext,
        errorPolicy: ErrorPolicy.all,
        fetchPolicy: FetchPolicy.noCache,
      ),
    );
    return decodeServerMutation(
      response,
      select: (final data) => data.backup.connectImportSource,
      decodePayload: (final mutation) => mutation.importSource == null
          ? null
          : ImportSource.fromGraphQL(mutation.importSource!),
    );
  }

  Future<ImportPreview> getImportPreview({
    required final String settingsSnapshotId,
    required final List<String> serviceSnapshotIds,
  }) async {
    final client = await getClient();
    return ImportPreview.fromGraphQL(
      requireServerApiData(
        await client.query$ImportPreview(
          Options$Query$ImportPreview(
            variables: Variables$Query$ImportPreview(
              settingsSnapshotId: settingsSnapshotId,
              serviceSnapshotIds: serviceSnapshotIds,
            ),
            fetchPolicy: FetchPolicy.noCache,
          ),
        ),
      ).backup.importPreview,
    );
  }

  Future<ServerMutationResult<ServerJob>> restoreFromImportSource(
    final ImportPlan plan,
  ) async {
    final client = await getClient();
    final response = await client.mutate$RestoreFromImportSource(
      Options$Mutation$RestoreFromImportSource(
        variables: Variables$Mutation$RestoreFromImportSource(
          plan: Input$ImportRestoreInput(
            settingsSnapshotId: plan.settingsSnapshotId,
            serviceSnapshotIds: plan.serviceSnapshotIds,
            usernames: plan.usernames,
            useBackupTor: plan.useBackupTor,
            continueInSameStorage: plan.continueInSameStorage,
            dailyBackups: plan.dailyBackups,
          ),
        ),
        errorPolicy: ErrorPolicy.all,
        fetchPolicy: FetchPolicy.noCache,
      ),
    );
    return decodeServerMutation(
      response,
      select: (final data) => data.backup.restoreFromImportSource,
      decodePayload: (final mutation) =>
          mutation.job == null ? null : ServerJob.fromGraphQL(mutation.job!),
    );
  }

  Future<ServerMutationResult<void>> disconnectImportSource() async {
    final client = await getClient();
    final response = await client.mutate$DisconnectImportSource(
      Options$Mutation$DisconnectImportSource(
        errorPolicy: ErrorPolicy.all,
        fetchPolicy: FetchPolicy.noCache,
      ),
    );
    return decodeServerMutation(
      response,
      select: (final data) => data.backup.disconnectImportSource,
    );
  }
}
