import "dart:async";

import "package:auto_route/auto_route.dart";
import "package:flutter_hooks/flutter_hooks.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:material_ui/material_ui.dart";

import "../../../config/ui_config.dart";
import "../../../theme/app_theme.dart";
import "../../../utils/context_extensions.dart";
import "../../../widgets/general_offline_message.dart";
import "../../../widgets/horizontal_symmetric_safe_area.dart";
import "../data/repository/history_entry_repository.dart";
import "../service/has_internet_connection.dart";
import "../service/radio_player_controller.dart";
import "audio_player_widget.dart";
import "broadcasts_section.dart";
import "now_playing_section.dart";
import "radio_luz_app_bar.dart";
import "radio_luz_socials_section.dart";
import "radio_luz_title.dart";

@RoutePage()
class RadioLuzView extends HookConsumerWidget {
  const RadioLuzView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.localize;
    final cappedTextScale = context.textScaler.clamp(maxScaleFactor: 1.7);
    final hasInternetAsync = ref.watch(hasInternetConnectionProvider);

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        unawaited(ref.read(radioControllerProvider.notifier).preload());
      });
      return null;
    }, []);

    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: cappedTextScale),
      child: HorizontalSymmetricSafeAreaScaffold(
        backgroundColor: context.colorScheme.primaryContainer,
        appBar: RadioLuzAppBar(context, logoSize: 55),
        body: ColoredBox(
          color: context.colorScheme.surfaceTint,
          child: Stack(
            children: (hasInternetAsync.value ?? true)
                ? [
                    RefreshIndicator(
                      onRefresh: () async {
                        // ignore: unused_result
                        await ref.refresh(historyEntryRepositoryProvider.future);
                      },
                      child: ListView(
                        key: MyAppConfig.verticalScrollableKey,
                        padding: const EdgeInsets.symmetric(vertical: RadioLuzConfig.horizontalBasePadding),
                        children: [
                          RadioLuzTitle(title: l10n.now_playing.toUpperCase()),
                          const SizedBox(height: 12),
                          const NowPlayingSection(),
                          const SizedBox(height: 24),
                          RadioLuzTitle(title: l10n.broadcast.toUpperCase()),
                          const SizedBox(height: 12),
                          const BroadcastsSection(),
                          const SizedBox(height: 20),
                          RadioLuzTitle(title: l10n.radio_luz_info.toUpperCase()),
                          const SizedBox(height: 12),
                          const _TextSection(),
                          const SizedBox(height: 12),
                          const RadioLuzSocialsSection(),
                          const SizedBox(height: 80),
                        ],
                      ),
                    ),
                    const Align(alignment: Alignment.bottomCenter, child: AudioPlayerWidget()),
                  ]
                : [
                    Center(
                      child: OfflineMessage(
                        context.localize.offline_error_message,
                        onRefresh: () => ref.invalidate(hasInternetConnectionProvider),
                      ),
                    ),
                  ],
          ),
        ),
      ),
    );
  }
}

class _TextSection extends StatelessWidget {
  const _TextSection();

  @override
  Widget build(BuildContext context) {
    final l10n = context.localize;

    return Padding(
      padding: const EdgeInsetsGeometry.symmetric(horizontal: RadioLuzConfig.horizontalBasePadding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 2,
        children: [
          Text(l10n.radio_luz_description1, style: context.textTheme.bodyLarge),
          Text(l10n.radio_luz_description2, style: context.textTheme.bodyLarge),
        ],
      ),
    );
  }
}
