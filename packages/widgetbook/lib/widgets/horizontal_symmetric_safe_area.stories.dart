import "package:material_ui/material_ui.dart";
import "package:topwr/widgets/horizontal_symmetric_safe_area.dart";
import "package:widgetbook/widgetbook.dart";

part "horizontal_symmetric_safe_area.stories.g.dart";

const meta = Meta(HorizontalSymmetricSafeArea.new);

final $default = HorizontalSymmetricSafeAreaStory(
  args: HorizontalSymmetricSafeAreaArgs(child: Arg.fixed(const Text("Content"))),
);
