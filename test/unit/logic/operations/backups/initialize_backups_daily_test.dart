import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pub_semver/pub_semver.dart';
import 'package:selfprivacy/logic/api_maps/graphql_maps/schema/backups.graphql.dart';
import 'package:selfprivacy/logic/api_maps/graphql_maps/server_api/server_api.dart';
import 'package:selfprivacy/logic/api_maps/graphql_maps/server_api/server_mutation_result.dart';
import 'package:selfprivacy/logic/connection/server_connection.dart';
import 'package:selfprivacy/logic/models/backup.dart';
import 'package:selfprivacy/logic/models/hive/backups_credential.dart';
import 'package:selfprivacy/logic/models/initialize_repository_input.dart';
import 'package:selfprivacy/logic/operations/backups/initialize_backups_operation.dart';

import '../../../../helpers/fixtures/backup_fixtures.dart';
import '../../../../helpers/fixtures/json_fixture.dart';

class _Api extends Mock implements ServerApi {}

BackupConfiguration _configuration({required final int? period}) {
  final json =
      loadJsonFixture('graphql/domain_reads.json')['BackupConfiguration']
          as Map<String, dynamic>;
  ((json['backup'] as Map<String, dynamic>)['configuration']
          as Map<String, dynamic>)['autobackupPeriod'] =
      period;
  return BackupConfiguration.fromGraphQL(
    Query$BackupConfiguration.fromJson(json).backup.configuration,
  );
}

ServerMutationResult<BackupConfiguration> _confirmed(
  final BackupConfiguration configuration,
) => ServerMutationResult(
  outcome: ServerMutationOutcome.confirmed,
  payload: ServerMutationPayload.available(configuration),
);

void main() {
  late _Api api;
  late ServerConnection connection;

  setUpAll(() {
    registerFallbackValue(
      const AutobackupQuotas(
        last: 0,
        daily: 0,
        weekly: 0,
        monthly: 0,
        yearly: 0,
      ),
    );
    registerFallbackValue(
      InitializeRepositoryInput(
        provider: BackupsProviderType.backblaze,
        locationId: '',
        locationName: '',
        login: '',
        password: '',
      ),
    );
  });

  setUp(() {
    api = _Api();
    connection = ServerConnection(
      api: api,
      serverId: 'server',
      isAttached: () => true,
    )..cache.setVersion(Version(3, 6, 0));
    connection.backups.configStore.push(_configuration(period: null));
    connection.backups.store.push(const []);
    when(
      () => api.setAutobackupQuotas(any()),
    ).thenAnswer((_) async => _confirmed(_configuration(period: null)));
  });
  tearDown(() => connection.dispose());

  Future<ServerMutationResult<BackupConfiguration>> run() =>
      InitializeBackupsOperation(
        repository: connection.backups,
        provider: null,
        bucketName: 'bucket',
        existingBucket: aBackblazeBucket(),
        saveBucket: (_) async {},
      ).run();

  test('new storage is used every day', () async {
    when(
      () => api.initializeRepository(any()),
    ).thenAnswer((_) async => _confirmed(_configuration(period: null)));
    when(
      () => api.setAutobackupPeriod(period: 1440),
    ).thenAnswer((_) async => _confirmed(_configuration(period: 1440)));
    final result = await run();
    expect(result.payload.value!.autobackupPeriod, const Duration(days: 1));
    final quotas =
        verify(() => api.setAutobackupQuotas(captureAny())).captured.single
            as AutobackupQuotas;
    expect(
      [quotas.last, quotas.daily, quotas.weekly, quotas.monthly, quotas.yearly],
      [3, 7, 4, 12, 2],
    );
  });

  test('a schedule that is already there stays', () async {
    when(
      () => api.initializeRepository(any()),
    ).thenAnswer((_) async => _confirmed(_configuration(period: 60)));
    final result = await run();
    expect(result.payload.value!.autobackupPeriod, const Duration(hours: 1));
    verifyNever(() => api.setAutobackupQuotas(any()));
  });

  test('the storage counts as set up when the schedule fails', () async {
    when(
      () => api.initializeRepository(any()),
    ).thenAnswer((_) async => _confirmed(_configuration(period: null)));
    when(() => api.setAutobackupPeriod(period: 1440)).thenAnswer(
      (_) async => ServerMutationResult(
        outcome: ServerMutationOutcome.indeterminate,
        payload: const ServerMutationPayload.unreadable(),
      ),
    );
    final result = await run();
    expect(result.outcome, ServerMutationOutcome.confirmed);
    expect(result.payload.value!.isInitialized, isTrue);
  });
}
