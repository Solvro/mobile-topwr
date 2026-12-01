import "package:cupertino_ui/cupertino_ui.dart";
import "package:fl_chart/fl_chart.dart";

import "../../../../parkings/parking_chart/chart_elements/chart_grid.dart";

class SksChartGridData extends FlGridData {
  SksChartGridData(BuildContext context, double horizontalInterval)
    : super(
        verticalInterval: 100,
        horizontalInterval: horizontalInterval != 0 ? horizontalInterval : null,
        getDrawingHorizontalLine: (value) => GridLine(context),
        getDrawingVerticalLine: (value) => GridLine(context),
      );
}
