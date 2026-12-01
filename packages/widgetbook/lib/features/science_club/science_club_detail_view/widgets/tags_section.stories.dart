import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:material_ui/material_ui.dart";
import "package:topwr/features/departments/departments_view/data/models/department.dart";
import "package:topwr/features/science_club/science_club_detail_view/widgets/tags_section.dart";
import "package:topwr/features/science_club/science_clubs_filters/model/tags.dart";
import "package:widgetbook/widgetbook.dart";

part "tags_section.stories.g.dart";

const meta = Meta(TagsSection.new);

final $default = TagsSectionStory(
  args: TagsSectionArgs(
    tags: Arg.fixed(IList(const [Tag(tag: "ai"), Tag(tag: "robotyka"), Tag(tag: "embedded")])),
  ),
);
