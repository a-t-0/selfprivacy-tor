import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:selfprivacy/config/backup_import_config.dart';
import 'package:selfprivacy/logic/api_maps/rest_maps/backblaze.dart';
import 'package:selfprivacy/logic/connection/server_connection.dart';
import 'package:selfprivacy/logic/get_it/resources_model.dart';

import '../../helpers/fixtures/backup_fixtures.dart';
import '../../helpers/fixtures/server_fixtures.dart';

class _Connection extends Mock implements ServerConnection {}

class _Resources extends Mock implements ResourcesModel {}

class _Backblaze extends Mock implements BackblazeApi {}

void main() {
  late _Connection connection;
  late _Resources resources;
  late _Backblaze backblaze;
  late ConnectionBackupImportGateway gateway;

  setUpAll(
    () => registerFallbackValue(
      BackblazeApiAuth(
        accountId: '',
        authorizationToken: '',
        apiUrl: '',
        canConfigureBackups: false,
      ),
    ),
  );

  setUp(() {
    connection = _Connection();
    resources = _Resources();
    backblaze = _Backblaze();
    when(() => connection.serverId).thenReturn('this');
    gateway = ConnectionBackupImportGateway(
      connection,
      resources: resources,
      createBackblazeApi: (_, _) => backblaze,
    );
  });

  test('offers the other servers, never this one or one without keys', () {
    when(() => resources.servers).thenReturn([
      for (final uuid in ['this', 'old', 'without-key', 'without-storage'])
        aServer(uuid: uuid),
    ]);
    when(() => resources.backblazeBucketFor(any())).thenReturn(null);
    when(
      () => resources.backblazeBucketFor('this'),
    ).thenReturn(aBackblazeBucket().copyWith(bucketName: 'mine'));
    when(
      () => resources.backblazeBucketFor('old'),
    ).thenReturn(aBackblazeBucket().copyWith(bucketName: 'old'));
    when(
      () => resources.backblazeBucketFor('without-key'),
    ).thenReturn(aBackblazeBucket().copyWith(applicationKey: ''));
    expect(gateway.savedStorages().values.single.bucketName, 'old');
  });

  test('a refused key is told apart from no connection', () async {
    when(
      () => backblaze.isApiTokenValid(any()),
    ).thenAnswer((_) async => GenericResult(success: true, data: false));
    expect(await gateway.openKey('id', 'key'), isNull);

    when(
      () => backblaze.isApiTokenValid(any()),
    ).thenAnswer((_) async => GenericResult(success: false, data: false));
    when(
      () => backblaze.getAuthorizationToken(),
    ).thenThrow(Exception('no connection'));
    await expectLater(gateway.openKey('id', 'key'), throwsException);
  });

  test('a key that can only read is enough', () async {
    when(
      () => backblaze.isApiTokenValid(any()),
    ).thenAnswer((_) async => InsufficientPermissions(data: false));
    when(() => backblaze.getAuthorizationToken()).thenAnswer(
      (_) async => BackblazeApiAuth(
        accountId: 'a',
        authorizationToken: 't',
        apiUrl: 'https://api001.backblazeb2.com',
        canConfigureBackups: false,
        bucketId: '1',
      ),
    );
    when(() => backblaze.getBuckets(any())).thenAnswer(
      (_) async => GenericResult(success: true, data: [(id: '1', name: 'old')]),
    );
    final access = (await gateway.openKey('id', 'key'))!;
    expect(access.storages.single.name, 'old');
    expect(access.isForWholeAccount, isFalse);
  });
}
