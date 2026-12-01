import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:material_ui/material_ui.dart";

import "../../../widgets/wide_tile_card.dart";
import "../../navigator/utils/navigation_commands.dart";
import "../data/models/guide_data.dart";

class GuideTile extends ConsumerWidget {
  const GuideTile(this.item, {super.key});
  final GuideData item;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PhotoTrailingWideTileCard(
      context,
      title: item.title,
      subtitle: item.shortDesc,
      directusPhotoUrl: item.image,
      onTap: () async {
        await ref.navigateGuideDetail(item.id);
      },
      crossAxisAlignment: CrossAxisAlignment.stretch,
    );
  }
}
