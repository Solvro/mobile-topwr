import "package:flutter/foundation.dart";
import "package:topwr/features/solvro_board_term_countdown/presentation/solvro_board_term_countdown.dart";
import "package:widgetbook/widgetbook.dart";

part "solvro_board_term_countdown.stories.g.dart";

const meta = Meta(SolvroBoardTermCountdownCard.new);

final $default = SolvroBoardTermCountdownCardStory(
  name: "Board term countdown",
  args: SolvroBoardTermCountdownCardArgs.fixed(
    endsAt: DateTime.now().add(const Duration(days: 123, hours: 4, minutes: 5, seconds: 6)),
  ),
);

final ended = SolvroBoardTermCountdownCardStory(
  name: "Board term ended",
  args: SolvroBoardTermCountdownCardArgs.fixed(endsAt: DateTime(2020)),
);
