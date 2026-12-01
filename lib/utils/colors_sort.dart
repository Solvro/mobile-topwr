import "package:material_ui/material_ui.dart";

extension ColorsSortX on List<Color> {
  void sortByLightness() {
    sort((a, b) {
      final lightnes1 = HSLColor.fromColor(a).lightness;
      final lightnes2 = HSLColor.fromColor(b).lightness;
      return lightnes1.compareTo(lightnes2);
    });
  }
}
