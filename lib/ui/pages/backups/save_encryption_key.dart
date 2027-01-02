import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:selfprivacy/logic/bloc/backups/backups_bloc.dart';
import 'package:selfprivacy/logic/models/backup_import.dart';
import 'package:selfprivacy/logic/models/hive/backblaze_bucket.dart';
import 'package:selfprivacy/ui/atoms/buttons/brand_button.dart';
import 'package:selfprivacy/ui/layouts/brand_hero_screen.dart';
import 'package:selfprivacy/ui/molecules/cards/animated_hidden_content_card.dart';
import 'package:selfprivacy/utils/platform_adapter.dart';

/// This fork: shown once, right after the backup storage is set up.
@RoutePage()
class SaveEncryptionKeyPage extends StatefulWidget {
  const SaveEncryptionKeyPage({super.key});

  @override
  State<SaveEncryptionKeyPage> createState() => _SaveEncryptionKeyPageState();
}

class _SaveEncryptionKeyPageState extends State<SaveEncryptionKeyPage> {
  bool _isSaved = false;

  Future<void> _copy(final String text) async {
    await PlatformAdapter.setClipboard(text);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.tr('basis.copied_to_clipboard'))),
      );
    }
  }

  @override
  Widget build(final BuildContext context) {
    final state = context.watch<BackupsBloc>().state;
    final BackblazeBucket? bucket = state.backblazeBucket;
    final key = state.encryptionKey ?? bucket?.encryptionKey;
    final hasEverything = bucket != null && bucket.applicationKey.isNotEmpty;
    return BrandHeroScreen(
      heroIcon: Icons.key_outlined,
      heroTitle: context.tr('backup_import.save_key_title'),
      heroSubtitle: context.tr('backup_import.save_key_subtitle'),
      bodyPadding: const EdgeInsets.all(16),
      children: [
        if (key == null)
          Text(context.tr('backup.backups_encryption_key_not_found'))
        else ...[
          AnimatedHiddenContentCard(
            buttonText: context.tr('backup.backups_encryption_key_show'),
            hiddenText: key,
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () => _copy(key),
            icon: const Icon(Icons.copy_all_outlined, size: 18),
            label: Text(context.tr('backup.backups_encryption_key_copy')),
          ),
          const SizedBox(height: 16),
          Text(
            context.tr(
              hasEverything
                  ? 'backup_import.save_key_needed'
                  : 'backup_import.save_key_needed_short',
            ),
          ),
          if (hasEverything) ...[
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: () => _copy(
                SavedBackupAccess.encode(bucket.copyWith(encryptionKey: key)),
              ),
              icon: const Icon(Icons.copy_all_outlined, size: 18),
              label: Text(context.tr('backup_import.save_key_copy_all')),
            ),
          ],
        ],
        const SizedBox(height: 16),
        CheckboxListTile(
          controlAffinity: ListTileControlAffinity.leading,
          value: _isSaved,
          onChanged: key == null
              ? null
              : (final value) => setState(() => _isSaved = value ?? false),
          title: Text(context.tr('backup_import.save_key_done')),
        ),
        const SizedBox(height: 16),
        BrandButton.filled(
          onPressed: _isSaved ? () => context.router.maybePop() : null,
          title: context.tr('basis.continue'),
        ),
      ],
    );
  }
}
