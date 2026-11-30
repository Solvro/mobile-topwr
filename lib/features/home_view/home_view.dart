import "package:auto_route/auto_route.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter/material.dart";
import "package:flutter/rendering.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../config/ui_config.dart";
import "../../theme/app_theme.dart";
import "../academic_calendar/widgets/academic_calendar_consumer.dart";
import "../academic_calendar/widgets/academic_schedule_link.dart";
import "../newsfeed/presentation/news_section.dart";
import "../planner_advert/widgets/banner_visibility.dart";
import "../planner_advert/widgets/planer_ad_badge.dart";
import "../planner_advert/widgets/planner_advert_widget.dart";
import "../remote_config/data/repository/remote_config_repository.dart";
import "../solvro_board_term_countdown/data/solvro_board_term_end_provider.dart";
import "../solvro_board_term_countdown/presentation/solvro_board_term_countdown.dart";
import "keep_alive_home_view_providers.dart";
import "widgets/logo_app_bar.dart";
import "widgets/nav_actions_section.dart";
import "widgets/science_clubs_section.dart";

@RoutePage()
class HomeView extends ConsumerWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final killSwitchEnabled = ref.watch(remoteConfigRepositoryProvider).value?.killswitchOfDoomAndDespair ?? false;
    final showSolvroBoardTermCountdown = ref.watch(solvroBoardTermEndProvider) != null;
    final sections = [
      if (killSwitchEnabled) const AcademicScheduleLink() else const AcademicCalendarConsumer(),
      if (showSolvroBoardTermCountdown) const SolvroBoardTermCountdown(),
      const NavActionsSection(),
      if (!killSwitchEnabled) const PlannerBannerVisibility(child: PlannerAdvertBanner()),
      const NewsSection(),
      const ScienceClubsSection(),
    ].lock;
    final navActionsIndex = sections.indexWhere((section) => section is NavActionsSection);

    return Scaffold(
      primary: false,
      backgroundColor: context.colorScheme.surface,
      appBar: LogoAppBar(
        context,
        actions: [if (!killSwitchEnabled) const PlannerBannerVisibility(reverseLogic: true, child: PlanerAdBadge())],
      ),
      body: KeepAliveHomeViewProviders(
        academicCalendarEnabled: !killSwitchEnabled,
        child: ListView.separated(
          scrollCacheExtent: const ScrollCacheExtent.pixels(500),
          key: MyAppConfig.verticalScrollableKey,
          itemBuilder: (context, index) => sections[index],
          separatorBuilder: (context, index) => SizedBox(
            height: index == navActionsIndex || index == navActionsIndex + 1 ? 0 : HomeViewConfig.paddingMedium,
          ),
          itemCount: sections.length,
          padding: const EdgeInsets.only(bottom: HomeViewConfig.paddingMedium),
        ),
      ),
    );
  }
}
