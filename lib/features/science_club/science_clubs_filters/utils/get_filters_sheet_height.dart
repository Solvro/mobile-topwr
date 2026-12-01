import "dart:math";

import "package:material_ui/material_ui.dart";

import "../../../../config/ui_config.dart";

double getFiltersSheetHeight(
  BuildContext context, {
  double prefferedHeightFactor = FilterConfig.bottomSheetHeightFactor,
}) {
  final height = MediaQuery.sizeOf(context).height;
  return min(
    FilterConfig.absoluteMaximumBottomSheetHeightFactor * height,
    max(height * prefferedHeightFactor, FilterConfig.minimalHeight),
  );
}
