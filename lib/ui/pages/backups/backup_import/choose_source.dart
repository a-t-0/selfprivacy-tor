part of 'backup_import.dart';

class _SourceStep extends StatelessWidget {
  const _SourceStep();

  @override
  Widget build(final BuildContext context) {
    final cubit = context.watch<BackupImportCubit>();
    final state = cubit.state;
    return _Step(
      title: context.tr('backup_import.source_title'),
      children: [
        SectionHeadline(title: context.tr('backup_import.source_saved')),
        for (final MapEntry(key: domain, value: bucket)
            in state.savedStorages.entries)
          ListTile(
            leading: const Icon(Icons.dns_outlined),
            title: Text(domain),
            subtitle: Text('Backblaze · ${bucket.bucketName}'),
            enabled: !state.isBusy,
            onTap: () => cubit.openSavedStorage(bucket),
          ),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.cloud_outlined),
          title: Text(context.tr('backup_import.source_other')),
          subtitle: Text(context.tr('backup_import.source_other_subtitle')),
          enabled: !state.isBusy,
          onTap: cubit.enterAnotherKey,
        ),
        const _PasteTile(),
      ],
    );
  }
}

class _PasteTile extends StatelessWidget {
  const _PasteTile();

  Future<void> _paste(final BuildContext context) async {
    final cubit = context.read<BackupImportCubit>();
    final messenger = ScaffoldMessenger.of(context);
    final wrong = context.tr('backup_import.source_paste_wrong');
    final text = await PlatformAdapter.getClipboard();
    if (!await cubit.openSavedText(text ?? '')) {
      messenger.showSnackBar(SnackBar(content: Text(wrong)));
    }
  }

  @override
  Widget build(final BuildContext context) => ListTile(
    leading: const Icon(Icons.content_paste_outlined),
    title: Text(context.tr('backup_import.source_paste')),
    subtitle: Text(context.tr('backup_import.source_paste_subtitle')),
    enabled: !context.watch<BackupImportCubit>().state.isBusy,
    onTap: () => _paste(context),
  );
}

class _KeyStep extends StatefulWidget {
  const _KeyStep();

  @override
  State<_KeyStep> createState() => _KeyStepState();
}

class _KeyStepState extends State<_KeyStep> {
  final _keyId = TextEditingController();
  final _applicationKey = TextEditingController();

  @override
  void dispose() {
    _keyId.dispose();
    _applicationKey.dispose();
    super.dispose();
  }

  @override
  Widget build(final BuildContext context) {
    final cubit = context.watch<BackupImportCubit>();
    return _Step(
      title: context.tr('backup_import.key_title'),
      subtitle: context.tr('backup_import.key_subtitle'),
      children: [
        const SizedBox(height: 8),
        TextField(
          controller: _keyId,
          autocorrect: false,
          enableSuggestions: false,
          decoration: InputDecoration(
            border: const OutlineInputBorder(),
            labelText: context.tr('backup_import.key_id'),
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _applicationKey,
          obscureText: true,
          autocorrect: false,
          enableSuggestions: false,
          decoration: InputDecoration(
            border: const OutlineInputBorder(),
            labelText: context.tr('backup_import.application_key'),
          ),
        ),
        const SizedBox(height: 16),
        ListenableBuilder(
          listenable: Listenable.merge([_keyId, _applicationKey]),
          builder: (final context, _) => BrandButton.filled(
            onPressed:
                cubit.state.isBusy ||
                    _keyId.text.trim().isEmpty ||
                    _applicationKey.text.trim().isEmpty
                ? null
                : () => cubit.submitKey(_keyId.text, _applicationKey.text),
            title: context.tr('basis.connect'),
          ),
        ),
        if (cubit.state.savedStorages.isEmpty) ...[
          const Divider(height: 32),
          const _PasteTile(),
        ],
      ],
    );
  }
}

class _StorageStep extends StatelessWidget {
  const _StorageStep();

  /// The app starts the names of the storages it makes with the time in milliseconds.
  static final _madeByApp = RegExp(r'^\d{13}-');

  @override
  Widget build(final BuildContext context) {
    final cubit = context.watch<BackupImportCubit>();
    final storages = List.of(cubit.state.access!.storages)
      ..sort((final a, final b) {
        final first = _madeByApp.hasMatch(a.name) ? 0 : 1;
        final second = _madeByApp.hasMatch(b.name) ? 0 : 1;
        return first != second ? first - second : b.name.compareTo(a.name);
      });
    return _Step(
      title: context.tr('backup_import.storage_title'),
      subtitle: context.tr('backup_import.storage_subtitle'),
      children: [
        for (final storage in storages)
          ListTile(
            leading: const Icon(Icons.inventory_2_outlined),
            title: Text(storage.name),
            onTap: () => cubit.chooseStorage(storage),
          ),
      ],
    );
  }
}

class _EncryptionKeyStep extends StatefulWidget {
  const _EncryptionKeyStep();

  @override
  State<_EncryptionKeyStep> createState() => _EncryptionKeyStepState();
}

class _EncryptionKeyStepState extends State<_EncryptionKeyStep> {
  final _encryptionKey = TextEditingController();

  @override
  void dispose() {
    _encryptionKey.dispose();
    super.dispose();
  }

  @override
  Widget build(final BuildContext context) {
    final cubit = context.watch<BackupImportCubit>();
    return _Step(
      title: context.tr('backup_import.encryption_key_title'),
      subtitle: context.tr('backup_import.encryption_key_subtitle'),
      children: [
        const SizedBox(height: 8),
        ListTile(
          leading: const Icon(Icons.inventory_2_outlined),
          title: Text(cubit.state.storage!.name),
        ),
        TextField(
          controller: _encryptionKey,
          obscureText: true,
          autocorrect: false,
          enableSuggestions: false,
          decoration: InputDecoration(
            border: const OutlineInputBorder(),
            labelText: context.tr('backup_import.encryption_key_title'),
          ),
        ),
        const SizedBox(height: 16),
        ListenableBuilder(
          listenable: _encryptionKey,
          builder: (final context, _) => BrandButton.filled(
            onPressed: cubit.state.isBusy || _encryptionKey.text.trim().isEmpty
                ? null
                : () => cubit.submitEncryptionKey(_encryptionKey.text),
            title: context.tr('backup_import.connect'),
          ),
        ),
      ],
    );
  }
}
