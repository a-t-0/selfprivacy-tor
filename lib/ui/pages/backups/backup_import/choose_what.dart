part of 'backup_import.dart';

class _MomentStep extends StatefulWidget {
  const _MomentStep();

  @override
  State<_MomentStep> createState() => _MomentStepState();
}

class _MomentStepState extends State<_MomentStep> {
  int _shown = 5;

  @override
  Widget build(final BuildContext context) {
    final cubit = context.watch<BackupImportCubit>();
    final state = cubit.state;
    final source = state.source!;
    final serviceId = state.serviceId;
    final cards = serviceId != null
        ? [
            for (final (index, snapshot) in source.of(serviceId).indexed)
              RadioSelectionCard(
                isSelected: state.chosen[serviceId] == snapshot,
                title: _title(context, index, snapshot.createdAt),
                subtitle: _describe(context, snapshot),
                onTap: () => cubit.chooseSnapshot(snapshot),
              ),
          ]
        : [
            if (source.behind.isNotEmpty || source.moments.isEmpty)
              RadioSelectionCard(
                isSelected: state.moment == null,
                title: context.tr('backup_import.newest_of_each'),
                subtitle: context.tr('backup_import.newest_of_each_subtitle'),
                onTap: cubit.chooseNewestOfEach,
              ),
            for (final (index, moment) in source.moments.indexed)
              RadioSelectionCard(
                isSelected: state.moment == moment,
                title: _title(context, index, moment.time),
                subtitle: context.plural(
                  'backup_import.moment_services',
                  moment.services.length,
                ),
                onTap: () => cubit.chooseMoment(moment),
              ),
          ];
    return _Step(
      title: context.tr('backup_import.moment_title'),
      subtitle: source.locationName,
      children: [
        if (serviceId == null)
          for (final snapshot in source.behind)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                context.tr(
                  'backup_import.behind',
                  namedArgs: {
                    'service': snapshot.serviceName,
                    'date': _date(context, snapshot.createdAt),
                  },
                ),
                style: TextStyle(color: _orange(context)),
              ),
            ),
        for (final card in cards.take(_shown))
          Padding(padding: const EdgeInsets.only(bottom: 8), child: card),
        if (cards.length > _shown)
          TextButton(
            onPressed: () => setState(() => _shown += 20),
            child: Text(context.tr('backup_import.show_more')),
          ),
        const SizedBox(height: 8),
        BrandButton.filled(
          onPressed: state.canContinue && !state.isBusy
              ? cubit.confirmMoment
              : null,
          title: context.tr('basis.continue'),
        ),
        if (serviceId == null)
          TextButton(
            onPressed: state.isBusy
                ? null
                : () {
                    cubit.chooseNewestOfEach();
                    unawaited(cubit.confirmMoment());
                  },
            child: Text(context.tr('backup_import.per_service')),
          ),
      ],
    );
  }
}

String _title(
  final BuildContext context,
  final int index,
  final DateTime time,
) => index == 0
    ? context.tr(
        'backup_import.latest',
        namedArgs: {'date': _date(context, time)},
      )
    : _date(context, time);

String _describe(final BuildContext context, final ImportSnapshot snapshot) => [
  if (snapshot.size != null) _size(snapshot.size),
  context.tr(
    snapshot.isAutomatic ? 'backup_import.automatic' : 'backup_import.by_hand',
  ),
].join(' · ');

class _SelectStep extends StatelessWidget {
  const _SelectStep({this.serviceName});

  final String? serviceName;

  @override
  Widget build(final BuildContext context) {
    final cubit = context.watch<BackupImportCubit>();
    final state = cubit.state;
    final services = context.watch<ServicesBloc>().state;
    final volumes = context.watch<VolumesBloc>().state;
    final preview = state.preview;
    final missing = missingSpace(
      snapshots: state.restoredServices,
      current: (final id) {
        final usage = services.getServiceById(id)?.storageUsage;
        return usage == null
            ? null
            : (used: usage.used.byte, volume: usage.volume);
      },
      freeOn: (final name) {
        final volume = volumes.getVolume(name);
        return volume.sizeTotal.byte == 0
            ? null
            : volume.sizeTotal.byte - volume.sizeUsed.byte;
      },
    );
    return _Step(
      title: context.tr('backup_import.select_title'),
      children: [
        if (state.settings case final settings?) ...[
          _SnapshotLine(
            snapshot: settings,
            title: context.tr('backup_import.settings'),
            subtitle: context.tr('backup_import.settings_subtitle'),
          ),
          if (state.restoresSettings &&
              preview != null &&
              !preview.isSameAddress)
            _AddressChoice(preview: preview),
        ],
        if (!state.isOneService)
          SectionHeadline(title: context.tr('backup_import.services')),
        for (final snapshot in state.services)
          _SnapshotLine(
            snapshot: snapshot,
            title: serviceName ?? snapshot.serviceName,
            subtitle: switch (state.problemOf(snapshot)) {
              final problem? => context.tr(problem.translationKey),
              null => _size(snapshot.size),
            },
            hasProblem: state.problemOf(snapshot) != null,
          ),
        if (missing > 0)
          _Warning(
            context.tr(
              'backup_import.no_space',
              namedArgs: {'size': _size(missing)},
            ),
          ),
        if (state.isReadingPreview)
          ListTile(
            leading: const SizedBox.square(
              dimension: 24,
              child: CircularProgressIndicator.adaptive(),
            ),
            title: Text(context.tr('backup_import.reading')),
          ),
        if (state.previewFailed)
          _Warning(
            context.tr('backup_import.preview_failed'),
            children: [
              TextButton(
                onPressed: cubit.refreshPreview,
                child: Text(context.tr('backup_import.preview_retry')),
              ),
            ],
          ),
        if (state.users.isNotEmpty) _Users(state: state),
        if (preview != null && preview.unreadableServices.isNotEmpty)
          _Warning(
            context.tr(
              'backup_import.users_unreadable',
              namedArgs: {
                'services': preview.unreadableServices
                    .map((final id) => state.chosen[id]?.serviceName ?? id)
                    .join(', '),
              },
            ),
          ),
        const SizedBox(height: 16),
        BrandButton.filled(
          onPressed: state.canContinue && missing == 0 ? cubit.next : null,
          title: context.tr('basis.continue'),
        ),
      ],
    );
  }
}

/// A tick and the date of the backup, which opens the other dates.
class _SnapshotLine extends StatelessWidget {
  const _SnapshotLine({
    required this.snapshot,
    required this.title,
    required this.subtitle,
    this.hasProblem = false,
  });

  final ImportSnapshot snapshot;
  final String title;
  final String subtitle;
  final bool hasProblem;

  Future<void> _pickDate(final BuildContext context) async {
    final cubit = context.read<BackupImportCubit>();
    final chosen = await showModalBottomSheet<ImportSnapshot>(
      useRootNavigator: false,
      context: context,
      isScrollControlled: true,
      builder: (final context) => DraggableScrollableSheet(
        expand: false,
        maxChildSize: 0.9,
        minChildSize: 0.4,
        initialChildSize: 0.6,
        builder: (final context, final scrollController) => ListView(
          controller: scrollController,
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              context.tr(
                'backup_import.pick_date',
                namedArgs: {'service': title},
              ),
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            for (final (index, other)
                in cubit.state.source!.of(snapshot.serviceId).indexed)
              ListTile(
                leading: Icon(
                  other == snapshot
                      ? Icons.radio_button_on_outlined
                      : Icons.radio_button_off_outlined,
                ),
                title: Text(_title(context, index, other.createdAt)),
                subtitle: Text(_describe(context, other)),
                onTap: () => Navigator.of(context).pop(other),
              ),
          ],
        ),
      ),
    );
    if (chosen != null && chosen != snapshot) {
      await cubit.chooseSnapshot(chosen);
    }
  }

  @override
  Widget build(final BuildContext context) {
    final cubit = context.watch<BackupImportCubit>();
    final state = cubit.state;
    final color = state.isOtherDate(snapshot) ? _orange(context) : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.leading,
          value: !hasProblem && state.ticked.contains(snapshot.serviceId),
          onChanged: hasProblem || state.isOneService
              ? null
              : (final value) =>
                    cubit.tick(snapshot.serviceId, isTicked: value ?? false),
          title: Text(title),
          subtitle: subtitle.isEmpty
              ? null
              : Text(
                  subtitle,
                  style: hasProblem
                      ? TextStyle(color: Theme.of(context).colorScheme.error)
                      : null,
                ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 48),
          child: TextButton.icon(
            onPressed: () => _pickDate(context),
            icon: Icon(Icons.arrow_drop_down, color: color),
            label: Text(
              _date(context, snapshot.createdAt),
              style: TextStyle(color: color),
            ),
          ),
        ),
      ],
    );
  }
}

class _AddressChoice extends StatelessWidget {
  const _AddressChoice({required this.preview});

  final ImportPreview preview;

  @override
  Widget build(final BuildContext context) {
    final cubit = context.watch<BackupImportCubit>();
    final state = cubit.state;
    final domains = {
      'theirs': preview.domain ?? '?',
      'ours': context.watch<AppReadinessCubit>().state.domain,
    };
    const gap = SizedBox(height: 8);
    return _Warning(
      context.tr('backup_import.address_differs'),
      children: [
        if (!preview.isSameDomain) ...[
          const SizedBox(height: 16),
          Text(context.tr('backup_import.domain_line', namedArgs: domains)),
          gap,
          RadioSelectionCard(
            isSelected: state.addressConfirmed,
            title: context.tr('backup_import.domain_keep', namedArgs: domains),
            subtitle: context.tr('backup_import.domain_keep_subtitle'),
            onTap: () => cubit.confirmAddress(isConfirmed: true),
          ),
          gap,
          RadioSelectionCard(
            isSelected: false,
            title: context.tr('backup_import.domain_back', namedArgs: domains),
            subtitle: context.tr('backup_import.domain_back_subtitle'),
            onTap: null,
          ),
        ],
        if (!preview.isSameTor) ...[
          const SizedBox(height: 16),
          Text(
            context.tr(
              preview.torEnabled
                  ? 'backup_import.tor_line_on'
                  : 'backup_import.tor_line_off',
            ),
          ),
          gap,
          RadioSelectionCard(
            isSelected: state.useBackupTor == false,
            title: context.tr('backup_import.tor_keep'),
            subtitle: context.tr('backup_import.tor_keep_subtitle'),
            onTap: () => cubit.chooseTor(useBackup: false),
          ),
          gap,
          RadioSelectionCard(
            isSelected: state.useBackupTor ?? false,
            title: context.tr(
              preview.torEnabled
                  ? 'backup_import.tor_back_on'
                  : 'backup_import.tor_back_off',
            ),
            subtitle: context.tr(
              preview.torEnabled
                  ? 'backup_import.tor_back_on_subtitle'
                  : 'backup_import.tor_back_off_subtitle',
            ),
            onTap: () => cubit.chooseTor(useBackup: true),
          ),
        ],
      ],
    );
  }
}

class _Users extends StatelessWidget {
  const _Users({required this.state});

  final BackupImportState state;

  @override
  Widget build(final BuildContext context) {
    final cubit = context.read<BackupImportCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeadline(
          title: context.tr('backup_import.users'),
          subtitle: context.tr('backup_import.users_subtitle'),
        ),
        for (final user in state.users)
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value:
                user.existsHere || !state.untickedUsers.contains(user.username),
            onChanged: user.existsHere
                ? null
                : (final value) =>
                      cubit.tickUser(user.username, isTicked: value ?? false),
            title: Text(user.username),
            subtitle: Text(
              user.existsHere
                  ? context.tr('backup_import.user_exists')
                  : context.tr(
                      'backup_import.user_create',
                      namedArgs: {
                        'services': user.foundIn
                            .map(
                              (final id) => state.chosen[id]?.serviceName ?? id,
                            )
                            .join(', '),
                      },
                    ),
            ),
          ),
        if (state.usersLeftOut.isNotEmpty)
          _Warning(
            context.tr(
              'backup_import.user_left_out',
              namedArgs: {'users': state.usersLeftOut.join(', ')},
            ),
          ),
      ],
    );
  }
}
