import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:material_ui/material_ui.dart";

import "../../../../config/ui_config.dart";
import "../../../../theme/app_theme.dart";

class BulletList extends StatelessWidget {
  final IList<String> items;

  const BulletList({super.key, required this.items, this.fontSize = 13});
  final double fontSize;
  @override
  Widget build(BuildContext context) {
    final nonEmptyItems = items.where((item) => item.trim().isNotEmpty).toIList();

    return MediaQuery.removePadding(
      removeBottom: true,
      context: context,
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: nonEmptyItems.length,
        itemBuilder: (context, index) {
          final item = nonEmptyItems[index];
          return Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: "\u2022 ",
                  style: context.textTheme.bodyLarge?.copyWith(fontSize: fontSize + 3),
                ),
                TextSpan(
                  text: item,
                  style: context.textTheme.bodyLarge?.copyWith(
                    fontSize: fontSize,
                    height: DigitalGuideConfig.accessibleLineHeight,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
