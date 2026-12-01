import "package:material_ui/material_ui.dart";
import "package:topwr/features/parkings/parkings_view/widgets/parking_favourite.dart";
import "package:widgetbook/widgetbook.dart";

part "favourite_icon.stories.g.dart";

class FavouriteIconStoryKnobs {
  final Color color;
  FavouriteIconStoryKnobs({required this.color});
}

const meta = Meta(FavouriteIcon.new, argsType: FavouriteIconStoryKnobs.new);

final defaults = _Defaults(
  builder: (context, args) => FavouriteIcon(icon: Icons.favorite, color: args.color),
);

final $default = FavouriteIconStory(args: FavouriteIconStoryKnobsArgs(color: ColorArg(const Color(0xFFE53935))));
