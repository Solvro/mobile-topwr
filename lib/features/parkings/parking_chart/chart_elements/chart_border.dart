import "package:fl_chart/fl_chart.dart";
import "package:material_ui/material_ui.dart";

import "../../../../theme/app_theme.dart";

class ChartBorder extends FlBorderData {
  ChartBorder(BuildContext context)
    : super(show: true, border: Border.all(color: context.colorScheme.tertiary, width: 0.5));
}
