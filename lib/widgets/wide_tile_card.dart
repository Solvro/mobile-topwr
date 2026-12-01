import "package:material_ui/material_ui.dart";

import "../api_base_rest/shared_models/image_data.dart";
import "../config/ui_config.dart";
import "../services/haptics/app_haptics.dart";
import "../theme/app_theme.dart";
import "../utils/context_extensions.dart";
import "dual_text_max_lines.dart";
import "rest_api_image.dart";

class PhotoTrailingWideTileCard extends WideTileCard {
  PhotoTrailingWideTileCard(
    BuildContext context, {
    ImageData? directusPhotoUrl,
    required super.title,
    super.subtitle,
    super.onTap,
    super.isActive,
    super.activeGradient,
    super.activeShadows,
    super.key,
    super.crossAxisAlignment,
    BoxFit boxFit = BoxFit.cover,
    Widget? customPlaceholder,
  }) : super(
         trailing: SizedBox(
           height: context.textScaler.scale(WideTileCardConfig.imageSize),
           width: WideTileCardConfig.imageSize,
           child: directusPhotoUrl != null ? RestApiImage(directusPhotoUrl, boxFit: boxFit) : customPlaceholder,
         ),
       );
}

class WideTileCard extends StatelessWidget {
  const WideTileCard({
    required this.title,
    this.subtitle = "",
    this.subtitleWidget,
    this.trailing,
    this.onTap,
    this.activeGradient,
    this.isActive = false,
    this.activeShadows = WideTileCardConfig.defaultActiveShadows,
    this.crossAxisAlignment = CrossAxisAlignment.start,
    super.key,
    this.showBadge = false,
    this.showStrategicBadge = false,
    this.fixedTrailingHeight = true,
    this.contentPadding = const EdgeInsets.only(
      left: WideTileCardConfig.basePadding,
      top: WideTileCardConfig.basePadding,
      right: WideTileCardConfig.basePadding * 1.04,
    ),
  });

  final String title;
  final String? subtitle;
  final Widget? subtitleWidget;
  final Widget? trailing;

  final bool isActive;

  final VoidCallback? onTap;

  final List<BoxShadow>? activeShadows;
  final LinearGradient? activeGradient;
  final CrossAxisAlignment crossAxisAlignment;
  final bool showBadge;
  final bool showStrategicBadge;
  final bool fixedTrailingHeight;
  final EdgeInsetsGeometry contentPadding;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.all(WideTileCardConfig.radius),
      child: Material(
        child: InkWell(
          onTap: AppHaptics.wrapperSelection(onTap),
          child: Ink(
            decoration: BoxDecoration(
              gradient: isActive ? activeGradient : null,
              color: context.colorScheme.surfaceTint,
              borderRadius: const BorderRadius.all(WideTileCardConfig.radius),
              boxShadow: isActive ? activeShadows : null,
            ),
            child: SizedBox(
              height: fixedTrailingHeight
                  ? context.textScaler.clamp(maxScaleFactor: 2).scale(WideTileCardConfig.imageSize)
                  : null,
              child: Row(
                crossAxisAlignment: crossAxisAlignment,
                children: [
                  Expanded(
                    child: _TitlesColumn(
                      title,
                      subtitle,
                      subtitleWidget: subtitleWidget,
                      showBadge: showBadge,
                      showStrategicBadge: showStrategicBadge,
                      isActive: isActive,
                      contentPadding: contentPadding,
                    ),
                  ),
                  const SizedBox(width: 16),
                  ?trailing,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TitlesColumn extends StatelessWidget {
  const _TitlesColumn(
    this.title,
    this.subtitle, {
    this.subtitleWidget,
    required this.isActive,
    required this.contentPadding,
    this.showBadge = false,
    this.showStrategicBadge = false,
  });

  final String title;
  final String? subtitle;
  final Widget? subtitleWidget;
  final bool isActive;
  final bool showBadge;
  final bool showStrategicBadge;
  final EdgeInsetsGeometry contentPadding;
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final textColor = isActive ? context.colorScheme.surface : null;
        final textTheme = context.textTheme;

        return Padding(
          padding: contentPadding,
          child: subtitleWidget == null
              ? DualTextMaxLines(
                  title: title,
                  titleStyle: textTheme.titleLarge?.copyWith(color: textColor),
                  subtitle: subtitle,
                  subtitleStyle: textTheme.bodyLarge?.copyWith(color: textColor),
                  spacing: WideTileCardConfig.titlesSpacing,
                  maxTotalLines: context.textScaleFactor > 1.5 ? 5 : 4,
                  showVerifiedBadge: showBadge,
                  showStrategicBadge: showStrategicBadge,
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: textTheme.titleLarge?.copyWith(color: textColor)),
                    const SizedBox(height: WideTileCardConfig.titlesSpacing),
                    subtitleWidget!,
                  ],
                ),
        );
      },
    );
  }
}
