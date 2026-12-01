import "package:flutter/foundation.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:material_ui/material_ui.dart";

import "../../firebase_init.dart" show requestFCMPermission;
import "../../hooks/use_effect_on_init.dart";
import "../../services/translations_service/data/preferred_lang_repository.dart";
import "../../utils/unwaited_microtask.dart";
import "../branches/data/repository/branch_repository.dart";
import "../branches/presentation/branch_dialog.dart";
import "../home_view/widgets/web_version_prompt.dart";
import "../settings/widgets/language_settings_dialog.dart";
import "entry_dialogs_have_started.dart";
import "show_changelog.dart";

class ShowEntryDialogWrapper extends HookConsumerWidget {
  const ShowEntryDialogWrapper({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    useEffectOnInit(() {
      if (ref.read(entryDialogsHaveStartedProvider)) {
        return null;
      }
      unwaitedMicrotask(() async {
        if (ref.read(entryDialogsHaveStartedProvider)) {
          return;
        }
        ref.read(entryDialogsHaveStartedProvider.notifier).markStarted();
        if (context.mounted) {
          final preferredLanguage = await ref.read(preferredLanguageRepositoryProvider.future);
          if (preferredLanguage == null && context.mounted) {
            await LanguageDialog.show(context, isFirstTimeMode: true);
          }
        }
        if (kIsWeb && context.mounted) {
          await showWebVersionDialog(context);
        }
        if (context.mounted) {
          final branch = await ref.read(branchRepositoryProvider.future);
          if (branch == null && context.mounted) {
            await BranchDialog.show(context, isFirstTimeMode: true);
          }
        }
        if (context.mounted) {
          await showChangelog(context, ref);
        }
        if (context.mounted) {
          await requestFCMPermission();
        }
      });
      return null;
    });
    return child;
  }
}
