import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:selfprivacy/logic/bloc/backups/backups_bloc.dart';
import 'package:selfprivacy/logic/bloc/server_jobs/server_jobs_bloc.dart';
import 'package:selfprivacy/logic/bloc/services/services_bloc.dart';
import 'package:selfprivacy/logic/bloc/tokens/tokens_bloc.dart';
import 'package:selfprivacy/logic/bloc/volumes/volumes_bloc.dart';
import 'package:selfprivacy/logic/cubit/app_readiness/app_readiness_cubit.dart';
import 'package:selfprivacy/logic/cubit/backup_import/backup_import_cubit.dart';
import 'package:selfprivacy/logic/models/json/server_job.dart';
import 'package:selfprivacy/ui/pages/backups/backup_choice.dart';
import 'package:selfprivacy/ui/pages/backups/backup_import/backup_import.dart';
import 'package:selfprivacy/ui/pages/backups/save_encryption_key.dart';
import 'package:selfprivacy/ui/router/router.dart';

import '../../helpers/fixtures/backup_fixtures.dart';
import '../../helpers/fixtures/backup_import_fixtures.dart';
import '../../helpers/fixtures/server_fixtures.dart';
import '../../helpers/preview_router.dart';
import '../../helpers/widget_harness.dart';

class _Backups extends Mock implements BackupsBloc {}

class _ServerJobs extends Mock implements ServerJobsBloc {}

class _Services extends Mock implements ServicesBloc {}

class _Volumes extends Mock implements VolumesBloc {}

class _Tokens extends Mock implements TokensBloc {}

class _Readiness extends Mock implements AppReadinessCubit {}

void main() {
  late FakeImportGateway gateway;
  late PreviewRouter router;
  late StreamController<ServerJobsState> jobs;
  late StreamController<BackupsState> backupStates;
  late _Backups backups;

  setUpAll(() async {
    await setUpWidgetTestHarness();
    registerFallbackValue(const SaveEncryptionKeyRoute());
  });

  setUp(() {
    gateway = FakeImportGateway();
    router = PreviewRouter();
    jobs = StreamController.broadcast();
    backupStates = StreamController.broadcast();
    backups = _Backups();
    when(() => backups.state).thenReturn(const BackupsUninitialized());
    when(() => backups.stream).thenAnswer((_) => backupStates.stream);
    when(() => backups.isClosed).thenReturn(false);
    when(() => router.push<void>(any())).thenAnswer((_) async {});
    when(() => router.replace<Object?>(any())).thenAnswer((_) async => null);
  });

  tearDown(() async {
    await jobs.close();
    await backupStates.close();
  });

  Future<void> pump(final WidgetTester tester, final Widget page) async {
    tester.view.physicalSize = const Size(700, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final serverJobs = _ServerJobs();
    final services = _Services();
    final volumes = _Volumes();
    final tokens = _Tokens();
    final readiness = _Readiness();
    when(() => serverJobs.state).thenReturn(ServerJobsListEmptyState());
    when(() => serverJobs.stream).thenAnswer((_) => jobs.stream);
    when(() => services.state).thenReturn(ServicesInitial());
    when(() => services.stream).thenAnswer((_) => const Stream.empty());
    when(() => volumes.state).thenReturn(VolumesInitial());
    when(() => volumes.stream).thenAnswer((_) => const Stream.empty());
    when(() => tokens.stream).thenAnswer((_) => const Stream.empty());
    when(() => readiness.state).thenReturn(ServerConfigured(aServer()));
    when(() => readiness.stream).thenAnswer((_) => const Stream.empty());
    await pumpForTest(
      tester,
      MultiBlocProvider(
        providers: [
          BlocProvider<BackupsBloc>.value(value: backups),
          BlocProvider<ServerJobsBloc>.value(value: serverJobs),
          BlocProvider<ServicesBloc>.value(value: services),
          BlocProvider<VolumesBloc>.value(value: volumes),
          BlocProvider<TokensBloc>.value(value: tokens),
          BlocProvider<AppReadinessCubit>.value(value: readiness),
        ],
        child: router.wrap(page),
      ),
    );
  }

  Future<BackupImportCubit> openWizard(
    final WidgetTester tester, {
    final String? serviceId,
  }) async {
    final cubit = BackupImportCubit(
      gateway: gateway,
      hasOwnStorage: false,
      serviceId: serviceId,
    );
    addTearDown(cubit.close);
    await cubit.load();
    await pump(
      tester,
      BlocProvider.value(
        value: cubit,
        child: BackupImportPage(
          serviceId: serviceId,
          serviceName: serviceId == null ? null : 'Nextcloud',
        ),
      ),
    );
    return cubit;
  }

  Future<void> tap(final WidgetTester tester, final String text) async {
    await tester.ensureVisible(find.text(text).last);
    await tester.tap(find.text(text).last);
    await tester.pumpAndSettle();
  }

  bool canTap(final WidgetTester tester, final String text) =>
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, text))
          .onPressed !=
      null;

  testWidgets('walks from the saved storage to the finished restore', (
    final tester,
  ) async {
    gateway
      ..source = aSource(isInUse: true)
      ..previewAnswer = otherAddressPreview;
    await openWizard(tester);

    await tap(tester, 'old.example');
    expect(find.text('The newest of each'), findsOneWidget);
    expect(find.textContaining('Gitea: last on'), findsOneWidget);
    await tap(tester, 'Continue');

    expect(find.textContaining('another address'), findsOneWidget);
    expect(canTap(tester, 'Continue'), isFalse);
    await tap(tester, 'Keep ${aServer().domain.domainName}');
    expect(canTap(tester, 'Continue'), isFalse);
    await tap(tester, 'Keep this server’s setting');
    expect(canTap(tester, 'Continue'), isTrue);
    await tap(tester, 'Continue');

    expect(find.textContaining('still uses this storage'), findsOneWidget);
    expect(canTap(tester, 'Continue'), isFalse);
    await tap(tester, 'The old server is off for good, or its backups are off');
    await tap(tester, 'Continue');

    expect(find.textContaining('no safety copy'), findsOneWidget);
    await tap(tester, 'Restore now');
    expect(gateway.plans.single.useBackupTor, isFalse);
    expect(find.text('Restoring'), findsWidgets);

    jobs.add(
      ServerJobsListWithJobsState(
        serverJobList: [
          aBackupJob(uid: 'restore', status: JobStatusEnum.finished),
        ],
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Your server is back'), findsOneWidget);
    expect(gateway.kept, hasLength(1));
  });

  testWidgets('another date can be picked per service', (final tester) async {
    final cubit = await openWizard(tester);
    await tap(tester, 'old.example');
    await tap(tester, 'Continue');
    final date = find.textContaining('Jan 2, 2027').last;
    await tester.tap(date);
    await tester.pumpAndSettle();
    expect(find.text('Nextcloud: which backup?'), findsOneWidget);
    await tester.tap(find.textContaining('Jan 1, 2027').last);
    await tester.pumpAndSettle();
    expect(cubit.state.chosen['nextcloud']!.createdAt.day, 1);
  });

  testWidgets('names the person whose files nobody could open', (
    final tester,
  ) async {
    await openWizard(tester);
    await tap(tester, 'old.example');
    await tap(tester, 'Continue');
    await tap(tester, 'bob');
    expect(find.textContaining('Nobody could open'), findsOneWidget);
  });

  testWidgets('one service: no settings, no storage question', (
    final tester,
  ) async {
    await openWizard(tester, serviceId: 'nextcloud');
    await tap(tester, 'old.example');
    await tap(tester, 'Continue');
    expect(find.text('Server settings'), findsNothing);
    await tap(tester, 'Continue');
    expect(find.text('Ready to restore'), findsWidgets);
    await tap(tester, 'Restore now');
    expect(gateway.plans.single.settingsSnapshotId, isNull);
  });

  testWidgets('a server that cannot do it yet has to be updated', (
    final tester,
  ) async {
    gateway.supported = false;
    await openWizard(tester);
    expect(find.textContaining('Update the server first'), findsOneWidget);
  });

  testWidgets('the key page lets go only after the tick', (final tester) async {
    final copied = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (final call) async {
        if (call.method == 'Clipboard.setData') {
          copied.add((call.arguments as Map)['text'] as String);
        }
        return null;
      },
    );
    when(() => backups.state).thenReturn(
      BackupsInitialized(
        backupConfig: aBackupConfiguration(),
        backblazeBucket: aBackblazeBucket(),
      ),
    );
    await pump(tester, const SaveEncryptionKeyPage());
    expect(canTap(tester, 'Continue'), isFalse);
    await tap(tester, 'Copy everything');
    expect(copied.single, contains(aBackblazeBucket().applicationKey));
    await tap(tester, 'I have saved the key somewhere else');
    expect(canTap(tester, 'Continue'), isTrue);
  });

  testWidgets('a new backup ends on the key page', (final tester) async {
    await pump(tester, const BackupChoicePage());
    backupStates
      ..add(const BackupsInitializing())
      ..add(BackupsInitialized(backupConfig: aBackupConfiguration()));
    await tester.pump(const Duration(seconds: 1));
    expect(
      verify(() => router.replace<Object?>(captureAny())).captured.single,
      isA<SaveEncryptionKeyRoute>(),
    );
  });
}
