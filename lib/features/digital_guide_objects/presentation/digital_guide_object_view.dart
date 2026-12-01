import "package:auto_route/auto_route.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:material_ui/material_ui.dart";

import "../../../config/ui_config.dart";
import "../../../gen/assets.gen.dart";
import "../../../utils/context_extensions.dart";
import "../../../utils/determine_contact_icon.dart";
import "../../../widgets/detail_views/contact_section.dart";
import "../../../widgets/detail_views/detail_view_app_bar.dart";
import "../../../widgets/horizontal_symmetric_safe_area.dart";
import "../../../widgets/my_error_widget.dart";
import "../../../widgets/zoomable_images.dart";
import "../../digital_guide/presentation/widgets/accessibility_button.dart";
import "../../digital_guide/presentation/widgets/accessibility_information_cards_list.dart";
import "../../digital_guide/presentation/widgets/digital_guide_data_source_link.dart";
import "../../digital_guide/presentation/widgets/digital_guide_loading_view.dart";
import "../../digital_guide/presentation/widgets/headlines_section.dart";
import "../../digital_guide/presentation/widgets/report_change_button.dart";
import "../data/models/digital_guide_object_model.dart";
import "../data/repositories/digital_guide_object_repository.dart";
import "digital_g_objects_featers_list.dart";

@RoutePage()
class DigitalGuideObjectView extends ConsumerWidget {
  const DigitalGuideObjectView({@PathParam("id") required this.ourId, @QueryParam("type") this.type = "building"});

  final String ourId;
  final String type;

  DigitalGuideOtherObjectType get _typeEnum => DigitalGuideOtherObjectType.values.firstWhere(
    (e) => e.name == type,
    orElse: () => DigitalGuideOtherObjectType.building,
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncDigitalGuideData = ref.watch(digitalGuideObjectRepositoryProvider(ourId, _typeEnum));
    return asyncDigitalGuideData.when(
      data: (data) {
        return _DigitalGObjectView(data.digitalGuideData, data.photoUrl);
      },
      error: (error, stackTrace) {
        return HorizontalSymmetricSafeAreaScaffold(
          appBar: DetailViewAppBar(),
          body: MyErrorWidget(error, stackTrace: stackTrace),
        );
      },
      loading: () => const DigitalGuideLoadingView(),
    );
  }
}

class _DigitalGObjectView extends ConsumerWidget {
  const _DigitalGObjectView(this.digitalGuideData, this.photoUrl);

  final DigitalGuideObjectModel digitalGuideData;
  final String? photoUrl;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final widgets1 = [
      const SizedBox(height: DigitalGuideConfig.heightSmall),
      HeadlinesSection(name: digitalGuideData.translations.pl.name, description: ""),
      ContactSection(
        shouldBeAccessible: true,
        list: [
          ContactIconsModel(
            text: digitalGuideData.translations.pl.address.replaceAll("ulica", "ul."),
            icon: Assets.svg.contactIcons.compass,
          ),
        ].lock,
        bottomSpace: [
          AccessibilityInformationCardsList(
            prefix: context.localize.polinka_prefix,
            accessibilityLevelType: context.localize.accessibility_level_feminine,
            accLevels: (
              accessibilityLevelForBlind: digitalGuideData.accessibilityLevelForBlind,
              accessibilityLevelForVisuallyImpaired: digitalGuideData.accessibilityLevelForVisuallyImpaired,
              accessibilityLevelForMotorDisability: digitalGuideData.accessibilityLevelForMotorDisability,
              accessibilityLevelForCognitiveDifficulties: digitalGuideData.accessibilityLevelForCognitiveDifficulties,
              accessibilityLevelForHardOfHearing: digitalGuideData.accessibilityLevelForHardOfHearing,
              accessibilityLevelForHighSensorySensitivity: digitalGuideData.accessibilityLevelForHighSensorySensitivity,
            ),
            accComments: (
              commentForBlind: digitalGuideData.translations.pl.accessibilityLevelForBlindComment,
              commentForVisuallyImpaired: digitalGuideData.translations.pl.accessibilityLevelForVisuallyImpairedComment,
              commentForMotorDisability: digitalGuideData.translations.pl.accessibilityLevelForMotorDisabilityComment,
              commentForCognitiveDifficulties:
                  digitalGuideData.translations.pl.accessibilityLevelForCognitiveDifficultiesComment,
              commentForHardOfHearing: digitalGuideData.translations.pl.accessibilityLevelForHardOfHearingComment,
              commentForHighSensorySensitivity:
                  digitalGuideData.translations.pl.accessibilityLevelForHighSensorySensitivityComment,
            ),
          ),
        ].lock,
      ),
      const SizedBox(height: DigitalGuideConfig.heightBig),
    ];

    final widgets2 = [
      const SizedBox(height: DigitalGuideConfig.heightBig),
      DigitalGuideDataSourceLink(),
      ReportChangeButton(),
      const SizedBox(height: DigitalGuideConfig.heightHuge),
    ];

    return HorizontalSymmetricSafeAreaScaffold(
      appBar: DetailViewAppBar(actions: [AccessibilityButton()]),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            excludeHeaderSemantics: true,
            expandedHeight: DetailViewsConfig.imageHeight,
            automaticallyImplyLeading: false,
            flexibleSpace: SizedBox(
              height: DetailViewsConfig.imageHeight,
              child: Focus(autofocus: true, child: ZoomableCachedImage(photoUrl)),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              return widgets1[index];
            }, childCount: widgets1.length),
          ),
          DigitalGuideObjectsFeaturesSliverList(digitalGuideData: digitalGuideData),
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              return widgets2[index];
            }, childCount: widgets2.length),
          ),
        ],
      ),
    );
  }
}
