import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:selfprivacy/config/backup_import_config.dart';
import 'package:selfprivacy/config/get_it_config.dart';
import 'package:selfprivacy/logic/bloc/backups/backups_bloc.dart';
import 'package:selfprivacy/logic/bloc/server_jobs/server_jobs_bloc.dart';
import 'package:selfprivacy/logic/bloc/services/services_bloc.dart';
import 'package:selfprivacy/logic/bloc/volumes/volumes_bloc.dart';
import 'package:selfprivacy/logic/connection/server_connection.dart';
import 'package:selfprivacy/logic/cubit/app_readiness/app_readiness_cubit.dart';
import 'package:selfprivacy/logic/cubit/backup_import/backup_import_cubit.dart';
import 'package:selfprivacy/logic/get_it/resources_model.dart';
import 'package:selfprivacy/logic/models/backup_import.dart';
import 'package:selfprivacy/logic/models/disk_size.dart';
import 'package:selfprivacy/logic/models/json/server_job.dart';
import 'package:selfprivacy/ui/atoms/buttons/brand_button.dart';
import 'package:selfprivacy/ui/atoms/cards/filled_card.dart';
import 'package:selfprivacy/ui/atoms/list_tiles/section_headline.dart';
import 'package:selfprivacy/ui/helpers/set_up_backup_storage.dart';
import 'package:selfprivacy/ui/layouts/brand_hero_screen.dart';
import 'package:selfprivacy/ui/molecules/cards/radio_selection_card.dart';
import 'package:selfprivacy/ui/molecules/cards/server_job_card.dart';
import 'package:selfprivacy/utils/platform_adapter.dart';

part 'choose_source.dart';
part 'choose_what.dart';
part 'finish.dart';

/// This fork: restores what another SelfPrivacy server backed up. With [serviceId], only that service.
@RoutePage()
class BackupImportPage extends StatelessWidget implements AutoRouteWrapper {
  const BackupImportPage({this.serviceId, this.serviceName, super.key});

  final String? serviceId;
  final String? serviceName;

  @override
  Widget wrappedRoute(final BuildContext context) => BlocProvider(
    create: (final context) {
      final cubit = BackupImportCubit(
        serviceId: serviceId,
        hasOwnStorage: context.read<BackupsBloc>().state is BackupsInitialized,
        gateway: ConnectionBackupImportGateway(
          context.read<ServerConnection>(),
          resources: getIt<ResourcesModel>(),
        ),
      );
      unawaited(cubit.load());
      return cubit;
    },
    child: this,
  );

  @override
  Widget build(final BuildContext context) {
    final cubit = context.watch<BackupImportCubit>();
    final state = cubit.state;
    final step = state.step;
    return PopScope(
      canPop: state.previousStep == null && !state.isBusy,
      onPopInvokedWithResult: (final didPop, _) {
        if (didPop) {
          unawaited(cubit.cancel());
        } else {
          cubit.back();
        }
      },
      child: BlocListener<ServerJobsBloc, ServerJobsState>(
        listener: (final context, final jobs) =>
            unawaited(cubit.observeJobs(jobs.serverJobList)),
        child: switch (step) {
          _ when state.isSupported == null => _Step(
            title: context.tr('backup_import.title'),
            children: [
              if (state.error == null)
                const Center(child: CircularProgressIndicator.adaptive())
              else
                BrandButton.filled(
                  onPressed: cubit.load,
                  title: context.tr('backup_import.try_again'),
                ),
            ],
          ),
          _ when !state.isSupported! => _Step(
            title: context.tr('backup_import.title'),
            children: [_Warning(context.tr('backup_import.not_supported'))],
          ),
          ImportStep.source => const _SourceStep(),
          ImportStep.key => const _KeyStep(),
          ImportStep.storage => const _StorageStep(),
          ImportStep.encryptionKey => const _EncryptionKeyStep(),
          ImportStep.moment => const _MomentStep(),
          ImportStep.select => _SelectStep(serviceName: serviceName),
          ImportStep.target => const _TargetStep(),
          ImportStep.review => const _ReviewStep(),
          ImportStep.progress => _ProgressStep(serviceName: serviceName),
        },
      ),
    );
  }
}

/// The frame of every page of the wizard: title, error, what it asks, and "Back".
class _Step extends StatelessWidget {
  const _Step({required this.title, required this.children, this.subtitle});

  final String title;
  final String? subtitle;
  final List<Widget> children;

  @override
  Widget build(final BuildContext context) {
    final cubit = context.watch<BackupImportCubit>();
    final state = cubit.state;
    return BrandHeroScreen(
      key: ValueKey(state.step),
      heroTitle: title,
      heroSubtitle: subtitle,
      heroIcon: Icons.settings_backup_restore_outlined,
      bodyPadding: const EdgeInsets.all(16),
      children: [
        if (state.isBusy) const LinearProgressIndicator(),
        if (state.error case final error?) _Warning(context.tr(error)),
        ...children,
        if (state.previousStep != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: TextButton(
              onPressed: state.isBusy ? null : cubit.back,
              child: Text(MaterialLocalizations.of(context).backButtonTooltip),
            ),
          ),
      ],
    );
  }
}

/// The red box.
class _Warning extends StatelessWidget {
  const _Warning(this.text, {this.children = const []});

  final String text;
  final List<Widget> children;

  @override
  Widget build(final BuildContext context) {
    final color = Theme.of(context).colorScheme.onErrorContainer;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: FilledCard(
        error: true,
        mergeSemantics: false,
        child: Material(
          type: MaterialType.transparency,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.warning_amber_outlined, color: color),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(text, style: TextStyle(color: color)),
                    ),
                  ],
                ),
                ...children,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

String _date(final BuildContext context, final DateTime time) =>
    DateFormat.yMMMEd(
      context.locale.toString(),
    ).add_Hm().format(time.toLocal());

String _size(final int? bytes) =>
    bytes == null ? '' : DiskSize(byte: bytes).toString();

Color _orange(final BuildContext context) =>
    Theme.of(context).brightness == Brightness.dark
    ? Colors.orange.shade300
    : Colors.orange.shade900;
