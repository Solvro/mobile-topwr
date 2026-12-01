import "package:material_ui/material_ui.dart";

import "../../data/model/multilayer_item.dart";
import "aed_tile.dart";
import "bicycle_shower_tile.dart";
import "building_tile.dart";
import "library_tile.dart";
import "pink_box_tile.dart";
import "polinka_tile.dart";

class MultilayerItemTile extends StatelessWidget {
  const MultilayerItemTile(this.item, {required this.isActive, super.key});

  final MultilayerItem item;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final localItem = item;
    return switch (localItem) {
      BuildingItem() => BuildingTile(localItem.building, isActive: isActive),
      PolinkaItem() => PolinkaTile(localItem.station, isActive: isActive),
      LibraryItem() => LibraryTile(localItem.library, isActive: isActive),
      AedItem() => AedTile(localItem.aed, isActive: isActive),
      BicycleShowerItem() => BicycleShowerTile(localItem.shower, isActive: isActive),
      PinkBoxItem() => PinkBoxTile(localItem.pinkBox, isActive: isActive),
    };
  }
}
