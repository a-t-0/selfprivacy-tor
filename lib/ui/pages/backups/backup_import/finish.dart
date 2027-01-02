part of 'backup_import.dart';

class _TargetStep extends StatelessWidget {
  const _TargetStep();

  @override
  Widget build(final BuildContext context) {
    final cubit = context.watch<BackupImportCubit>();
    final state = cubit.state;
    final source = state.source!;
    Widget card(
      final ImportTarget target,
      final String title,
      final String subtitle,
    ) => Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: RadioSelectionCard(
        isSelected: state.target == target,
        title: title,
        subtitle: subtitle,
        onTap: () => cubit.chooseTarget(target),
      ),
    );
    return _Step(
      title: context.tr('backup_import.target_title'),
      children: [
        if (state.hasOwnStorage)
          card(
            ImportTarget.own,
            context.tr('backup_import.target_own'),
            context.tr('backup_import.target_own_subtitle'),
          ),
        card(
          ImportTarget.same,
          context.tr('backup_import.target_same'),
          context.tr(
            'backup_import.target_same_subtitle',
            namedArgs: {'name': source.locationName},
          ),
        ),
        if (state.target == ImportTarget.same && source.isInUse)
          _Warning(
            context.tr(
              'backup_import.in_use',
              namedArgs: {
                'date': source.lastAutomaticBackup == null
                    ? '?'
                    : _date(context, source.lastAutomaticBackup!),
              },
            ),
            children: [
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                value: state.oldServerIsOff,
                onChanged: (final value) =>
                    cubit.confirmOldServerIsOff(isOff: value ?? false),
                title: Text(context.tr('backup_import.old_server_off')),
              ),
            ],
          ),
        if (!state.hasOwnStorage)
          card(
            ImportTarget.later,
            context.tr('backup_import.target_later'),
            context.tr('backup_import.target_later_subtitle'),
          ),
        if (state.target != ImportTarget.later)
          SwitchListTile(
            value: state.dailyBackups,
            onChanged: (final value) => cubit.setDailyBackups(isOn: value),
            title: Text(context.tr('backup_import.daily')),
          ),
        const SizedBox(height: 16),
        BrandButton.filled(
          onPressed: state.canContinue ? cubit.next : null,
          title: context.tr('basis.continue'),
        ),
      ],
    );
  }
}

class _ReviewStep extends StatelessWidget {
  const _ReviewStep();

  @override
  Widget build(final BuildContext context) {
    final cubit = context.watch<BackupImportCubit>();
    final state = cubit.state;
    final domain = context.watch<AppReadinessCubit>().state.domain;
    Widget line(final IconData icon, final String key, final String text) =>
        ListTile(
          leading: Icon(icon),
          title: Text(context.tr(key)),
          subtitle: Text(text),
        );
    return _Step(
      title: context.tr('backup_import.review_title'),
      children: [
        line(
          Icons.history,
          'backup_import.review_from',
          state.preview?.domain ?? state.source!.locationName,
        ),
        line(
          Icons.dns_outlined,
          'backup_import.review_to',
          domain.isEmpty
              ? context.tr('backup_import.review_this_server')
              : domain,
        ),
        line(
          Icons.settings_backup_restore_outlined,
          'backup_import.review_what',
          [
            if (state.restoresSettings)
              [
                context.tr('backup_import.settings'),
                _date(context, state.settings!.createdAt),
              ].join(': '),
            for (final snapshot in state.restoredServices)
              '${snapshot.serviceName}: ${_date(context, snapshot.createdAt)}',
          ].join('\n'),
        ),
        if (state.createdUsers.isNotEmpty)
          line(
            Icons.group_outlined,
            'backup_import.review_users',
            state.createdUsers.join(', '),
          ),
        if (!state.isOneService)
          line(
            Icons.cloud_outlined,
            'backup_import.review_target',
            switch (state.target) {
              ImportTarget.own => context.tr('backup_import.target_own'),
              ImportTarget.same => state.source!.locationName,
              ImportTarget.later => context.tr('backup_import.target_later'),
            },
          ),
        if (state.restoredServices.isNotEmpty)
          _Warning(
            [
              context.tr('backup_import.review_replace'),
              context.tr(
                state.hasOwnStorage
                    ? 'backup_import.review_safety'
                    : 'backup_import.review_no_safety',
              ),
            ].join(' '),
          ),
        Text(context.tr('backup_import.review_time')),
        const SizedBox(height: 16),
        BrandButton.filled(
          onPressed: state.isBusy ? null : cubit.start,
          title: context.tr('backup_import.start'),
        ),
      ],
    );
  }
}

class _ProgressStep extends StatelessWidget {
  const _ProgressStep({this.serviceName});

  final String? serviceName;

  Future<void> _toServer(final BuildContext context) async =>
      context.router.popUntilRoot();

  @override
  Widget build(final BuildContext context) {
    final cubit = context.watch<BackupImportCubit>();
    final state = cubit.state;
    final job = state.job!;
    final toServer = BrandButton.text(
      onPressed: () => _toServer(context),
      title: context.tr('backup_import.to_server'),
    );
    switch (job.status) {
      case JobStatusEnum.finished:
        final needsStorage =
            !state.isOneService &&
            state.target == ImportTarget.later &&
            context.watch<BackupsBloc>().state is BackupsUninitialized;
        return _Step(
          title: state.isOneService
              ? context.tr(
                  'backup_import.done_service_title',
                  namedArgs: {
                    'service': serviceName ?? state.services.first.serviceName,
                  },
                )
              : context.tr('backup_import.done_title'),
          children: [
            for (final snapshot in state.restoredServices)
              ListTile(
                leading: const Icon(Icons.check_circle_outline),
                title: Text(snapshot.serviceName),
                subtitle: Text(_date(context, snapshot.createdAt)),
              ),
            if (state.createdUsers.isNotEmpty)
              ListTile(
                leading: const Icon(Icons.group_outlined),
                title: Text(
                  context.tr(
                    'backup_import.done_users',
                    namedArgs: {'users': state.createdUsers.join(', ')},
                  ),
                ),
              ),
            ListTile(
              leading: const Icon(Icons.phone_android_outlined),
              title: Text(context.tr('backup_import.done_apps')),
            ),
            if (needsStorage) ...[
              ListTile(
                leading: const Icon(Icons.cloud_off_outlined),
                title: Text(context.tr('backup_import.done_storage')),
              ),
              BrandButton.filled(
                onPressed: () => setUpBackupStorage(context),
                title: context.tr('backup.initialize'),
              ),
            ],
            toServer,
          ],
        );
      case JobStatusEnum.error:
        return _Step(
          title: context.tr('backup_import.failed_title'),
          subtitle: context.tr('backup_import.failed_subtitle'),
          children: [
            _Warning(job.error ?? job.statusText ?? ''),
            BrandButton.filled(
              onPressed: cubit.tryAgain,
              title: context.tr('backup_import.try_again'),
            ),
            toServer,
          ],
        );
      case JobStatusEnum.created:
      case JobStatusEnum.running:
        return _Step(
          title: context.tr('backup_import.progress_title'),
          subtitle: context.tr('backup_import.progress_subtitle'),
          children: [
            ServerJobCard(serverJob: job),
            toServer,
          ],
        );
    }
  }
}
