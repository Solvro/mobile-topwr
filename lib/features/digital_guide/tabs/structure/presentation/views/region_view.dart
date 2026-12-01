import "package:auto_route/auto_route.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:material_ui/material_ui.dart";

import "../../../../../../config/ui_config.dart";
import "../../../../../../theme/app_theme.dart";
import "../../../../../../utils/context_extensions.dart";
import "../../../../../../widgets/detail_views/detail_view_app_bar.dart";
import "../../../../../../widgets/horizontal_symmetric_safe_area.dart";
import "../../../../../../widgets/loading_widgets/shimmer_loading.dart";
import "../../../../../../widgets/my_error_widget.dart";
import "../../../../../navigator/utils/navigation_commands.dart";
import "../../../../data/models/level.dart";
import "../../../../data/models/region.dart";
import "../../../../presentation/widgets/accessibility_button.dart";
import "../../../../presentation/widgets/accessibility_information_cards_list.dart";
import "../../data/models/toilet.dart";
import "../../domain/digital_guide_region_use_cases.dart";
import "region_data_sliver_list.dart";
import "region_data_sliver_list_item.dart";

@RoutePage()
class RegionView extends ConsumerWidget {
  const RegionView({required this.level, required this.region});

  final Level level;
  final Region region;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final regionDataAsync = ref.watch(digitalGuideRegionUseCasesProvider(region));

    return regionDataAsync.when(
      data: (regionData) => _RegionView(level: level, region: region, regionData: regionData),
      error: (error, stackTrace) => Scaffold(
        appBar: DetailViewAppBar(actions: [AccessibilityButton()]),
        body: MyErrorWidget(error, stackTrace: stackTrace),
      ),
      loading: () => const Center(
        child: ShimmeringEffect(child: ColoredBox(color: ShimmerLoadingConfig.placeholderColor)),
      ),
    );
  }
}

class _RegionView extends ConsumerWidget {
  const _RegionView({required this.level, required this.region, required this.regionData});

  final Level level;
  final Region region;
  final RegionData regionData;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sliverListItems = [
      RegionDataSliverListItem(
        text: (index) => regionData.corridors[index].translations.plTranslation.name,
        // ignore: solvro_config/add_haptic_feedback_on_user_interaction this is then passed to the DigitalGuideNavLink widget
        onTap: (index) => ref.navigateDigitalGuideCorridor(regionData.corridors[index]),
        itemCount: region.corridors.length,
      ),
      if (regionData.stairs.isNotEmpty)
        RegionDataSliverListItem(
          text: (index) => context.localize.stairs,
          // ignore: solvro_config/add_haptic_feedback_on_user_interaction this is then passed to the DigitalGuideNavLink widget
          onTap: (index) => ref.navigateDigitalGuideStairs(regionData.stairs[index].id),
          itemCount: region.stairs.length,
        ),
      if (regionData.stairways.isNotEmpty)
        RegionDataSliverListItem(
          text: (index) => regionData.stairways[index].translations.plTranslation.name,
          // ignore: solvro_config/add_haptic_feedback_on_user_interaction this is then passed to the DigitalGuideNavLink widget
          onTap: (index) => ref.navigateDigitalGuideStairway(regionData.stairways[index]),
          itemCount: region.stairways.length,
        ),
      if (regionData.ramps.isNotEmpty)
        RegionDataSliverListItem(
          text: (index) => context.localize.ramp,
          // ignore: solvro_config/add_haptic_feedback_on_user_interaction this is then passed to the DigitalGuideNavLink widget
          onTap: (index) => ref.navigateDigitalGuideRamps(regionData.ramps[index]),
          itemCount: region.ramps.length,
        ),
      RegionDataSliverListItem(
        text: (index) => context.localize.lift,
        // ignore: solvro_config/add_haptic_feedback_on_user_interaction this is then passed to the DigitalGuideNavLink widget
        onTap: (index) => ref.navigateLiftDetails(regionData.lifts[index], level.translations.plTranslation.name),
        itemCount: region.lifts.length,
      ),
      RegionDataSliverListItem(
        text: (index) => context.localize.lodge,
        // ignore: solvro_config/add_haptic_feedback_on_user_interaction this is then passed to the DigitalGuideNavLink widget
        onTap: (index) => ref.navigateDigitalGuideLodge(regionData.lodges[index]),
        itemCount: region.lodges.length,
      ),
      RegionDataSliverListItem(
        text: (index) => regionData.toilets[index].toiletType == ToiletType.men
            ? context.localize.men_toilet
            : context.localize.women_toilet,
        // ignore: solvro_config/add_haptic_feedback_on_user_interaction this is then passed to the DigitalGuideNavLink widget
        onTap: (index) => ref.navigateDigitalGuideToilet(regionData.toilets[index]),
        itemCount: region.toilets.length,
      ),
      RegionDataSliverListItem(
        text: (index) => regionData.rooms[index].translations.pl.name,
        // ignore: solvro_config/add_haptic_feedback_on_user_interaction this is then passed to the DigitalGuideNavLink widget
        onTap: (index) => ref.navigateRoomDetails(regionData.rooms[index]),
        itemCount: region.rooms.length,
      ),
      RegionDataSliverListItem(
        text: (index) => context.localize.parking,
        // ignore: solvro_config/add_haptic_feedback_on_user_interaction this is then passed to the DigitalGuideNavLink widget
        onTap: (index) => ref.navigateDigitalGuideParking(regionData.parkings[index]),
        itemCount: region.parkings.length,
      ),
      RegionDataSliverListItem(
        text: (index) => context.localize.information_point,
        // ignore: solvro_config/add_haptic_feedback_on_user_interaction this is then passed to the DigitalGuideNavLink widget
        onTap: (index) => ref.navigateDigitalGuideInformationPoint(regionData.informationPoints[index]),
        itemCount: region.informationPoints.length,
      ),
      RegionDataSliverListItem(
        text: (index) => context.localize.dressing_room,
        // ignore: solvro_config/add_haptic_feedback_on_user_interaction this is then passed to the DigitalGuideNavLink widget
        onTap: (index) => ref.navigateDigitalGuideDressingRoom(regionData.dressingRooms[index]),
        itemCount: region.dressingRooms.length,
      ),
    ];

    return HorizontalSymmetricSafeAreaScaffold(
      appBar: DetailViewAppBar(actions: [AccessibilityButton()]),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: DigitalGuideConfig.heightBig),
        child: CustomScrollView(
          slivers: [
            SliverList(
              delegate: SliverChildListDelegate([
                Text(
                  region.translations.plTranslation.name,
                  style: context.textTheme.headlineMedium?.copyWith(fontSize: DigitalGuideConfig.headlineFont),
                ),
                AccessibilityInformationCardsList(
                  prefix: context.localize.region_prefix,
                  accessibilityLevelType: context.localize.accessibility_level_feminine,
                  padding: DigitalGuideConfig.symetricalPaddingSmall,
                  accLevels: (
                    accessibilityLevelForBlind: region.accessibilityLevelForBlind,
                    accessibilityLevelForVisuallyImpaired: region.accessibilityLevelForVisuallyImpaired,
                    accessibilityLevelForMotorDisability: region.accessibilityLevelForMotorDisability,
                    accessibilityLevelForCognitiveDifficulties: region.accessibilityLevelForCognitiveDifficulties,
                    accessibilityLevelForHardOfHearing: region.accessibilityLevelForHardOfHearing,
                    accessibilityLevelForHighSensorySensitivity: region.accessibilityLevelForHighSensorySensitivity,
                  ),
                ),

                Text(
                  context.localize.region_location,
                  style: context.textTheme.bodyMedium?.copyWith(fontSize: DigitalGuideConfig.bodyFont),
                ),
                const SizedBox(height: DigitalGuideConfig.heightSmall),
                Text(
                  region.translations.plTranslation.location,
                  style: context.textTheme.bodyLarge?.copyWith(fontSize: DigitalGuideConfig.bodyFont),
                ),
                const SizedBox(height: DigitalGuideConfig.heightMedium),
              ]),
            ),
            ...sliverListItems.map(
              (regionDataSliverListItem) => RegionDataSliverList(regionDataSliverListItem: regionDataSliverListItem),
            ),
          ],
        ),
      ),
    );
  }
}
