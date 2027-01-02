import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:selfprivacy/logic/bloc/backups/backups_bloc.dart';
import 'package:selfprivacy/ui/atoms/buttons/brand_button.dart';
import 'package:selfprivacy/ui/atoms/icons/brand_icons.dart';
import 'package:selfprivacy/ui/helpers/set_up_backup_storage.dart';
import 'package:selfprivacy/ui/layouts/brand_hero_screen.dart';
import 'package:selfprivacy/ui/molecules/cards/radio_selection_card.dart';
import 'package:selfprivacy/ui/router/router.dart';

/// This fork: after the setup of a server, start a new backup or restore one? Closes itself when the server already has
/// backups.
@RoutePage()
class BackupChoicePage extends StatefulWidget {
  const BackupChoicePage({super.key});

  @override
  State<BackupChoicePage> createState() => _BackupChoicePageState();
}

class _BackupChoicePageState extends State<BackupChoicePage> {
  bool? _restore;
  bool _isSettingUp = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _onState(context.read<BackupsBloc>().state);
      }
    });
  }

  void _onState(final BackupsState state) {
    if (state is BackupsInitializing) {
      _isSettingUp = true;
    } else if (state is BackupsInitialized) {
      if (_isSettingUp) {
        _isSettingUp = false;
        unawaited(context.router.replace(const SaveEncryptionKeyRoute()));
      } else if (ModalRoute.of(context)?.isCurrent ?? true) {
        unawaited(context.router.maybePop());
      }
    }
  }

  Future<void> _continue() async {
    if (_restore!) {
      await context.pushRoute<void>(BackupImportRoute());
    } else {
      await setUpBackupStorage(context);
    }
  }

  @override
  Widget build(final BuildContext context) {
    final state = context.watch<BackupsBloc>().state;
    final isReady = state is BackupsUninitialized;
    return BlocListener<BackupsBloc, BackupsState>(
      listener: (final context, final state) => _onState(state),
      child: BrandHeroScreen(
        heroIcon: BrandIcons.save,
        heroTitle: context.tr('backup_import.choice_title'),
        heroSubtitle: context.tr('backup_import.choice_subtitle'),
        bodyPadding: const EdgeInsets.all(16),
        children: [
          RadioSelectionCard(
            isSelected: _restore == false,
            title: context.tr('backup_import.choice_new'),
            subtitle: context.tr('backup_import.choice_new_subtitle'),
            onTap: () => setState(() => _restore = false),
          ),
          const SizedBox(height: 16),
          RadioSelectionCard(
            isSelected: _restore ?? false,
            title: context.tr('backup_import.choice_restore'),
            subtitle: context.tr('backup_import.choice_restore_subtitle'),
            onTap: () => setState(() => _restore = true),
          ),
          const SizedBox(height: 16),
          if (state is BackupsUnavailable)
            Text(
              context.tr(
                state.isUnsupported
                    ? 'basis.feature_unsupported'
                    : 'basis.network_error',
              ),
            )
          else if (!isReady)
            const Center(child: CircularProgressIndicator.adaptive()),
          const SizedBox(height: 16),
          BrandButton.filled(
            onPressed: isReady && _restore != null ? _continue : null,
            title: context.tr('basis.continue'),
          ),
          const SizedBox(height: 8),
          BrandButton.text(
            onPressed: () => context.router.maybePop(),
            title: context.tr('backup_import.choice_later'),
          ),
        ],
      ),
    );
  }
}
