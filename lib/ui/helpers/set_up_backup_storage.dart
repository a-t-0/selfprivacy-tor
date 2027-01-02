import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:selfprivacy/logic/bloc/backups/backups_bloc.dart';
import 'package:selfprivacy/logic/bloc/tokens/tokens_bloc.dart';
import 'package:selfprivacy/logic/cubit/app_readiness/app_readiness_cubit.dart';
import 'package:selfprivacy/logic/models/hive/backups_credential.dart';
import 'package:selfprivacy/logic/models/provider_credential_reference.dart';
import 'package:selfprivacy/ui/router/router.dart';

/// Makes new backup storage for this server, with the Backblaze key that the user has or adds.
Future<void> setUpBackupStorage(final BuildContext context) async {
  final server = context.read<AppReadinessCubit>().state;
  final backups = context.read<BackupsBloc>();
  final state = backups.state;
  if (server is! ServerConfigured ||
      state is! BackupsUninitialized ||
      backups.isClosed) {
    return;
  }

  if (state.backblazeBucket != null) {
    backups.add(const InitializeBackupsRepository());
    return;
  }

  var credentials = context.read<TokensBloc>().state.backupsCredentials;
  if (credentials.isEmpty) {
    await context.pushRoute<void>(
      AddProviderTokenRoute(kind: ProviderCredentialKind.backups),
    );
    if (!context.mounted) {
      return;
    }
    credentials = context.read<TokensBloc>().state.backupsCredentials;
    if (credentials.isEmpty) {
      return;
    }
  }

  final credential = credentials.length == 1
      ? credentials.single.data
      : await showDialog<BackupsCredential>(
          context: context,
          useRootNavigator: false,
          builder: (final context) => SimpleDialog(
            title: Text(context.tr('backup.select_credential')),
            children: [
              for (final entry in credentials)
                SimpleDialogOption(
                  onPressed: () => Navigator.of(context).pop(entry.data),
                  child: Text(entry.data.maskedTokenId),
                ),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(context.tr('basis.cancel')),
                ),
              ),
            ],
          ),
        );
  if (credential == null || !context.mounted || backups.isClosed) {
    return;
  }

  final activeServer = context.read<AppReadinessCubit>().state;
  final currentState = backups.state;
  if (activeServer is! ServerConfigured ||
      activeServer.server.uuid != server.server.uuid ||
      !identical(context.read<BackupsBloc>(), backups) ||
      currentState is! BackupsUninitialized ||
      currentState.backblazeBucket != null ||
      !context.read<TokensBloc>().state.backupsCredentials.any(
        (final entry) => identical(entry.data, credential),
      )) {
    return;
  }

  backups.add(InitializeBackupsRepository(credential));
}
