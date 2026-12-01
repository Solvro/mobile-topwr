import "package:flutter_hooks/flutter_hooks.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:material_ui/material_ui.dart";

import "../../../config/ui_config.dart";
import "../../../theme/app_theme.dart";
import "../../../utils/context_extensions.dart";
import "../data/solvro_board_term_end_provider.dart";
import "../hooks/use_countdown.dart";
import "../utils/countdown_extensions.dart";

class SolvroBoardTermCountdown extends ConsumerWidget {
  const SolvroBoardTermCountdown({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final endsAt = ref.watch(solvroBoardTermEndProvider);
    if (endsAt == null) return const SizedBox.shrink();
    return SolvroBoardTermCountdownCard(endsAt: endsAt);
  }
}

class SolvroBoardTermCountdownCard extends HookWidget {
  const SolvroBoardTermCountdownCard({required this.endsAt, super.key});

  final DateTime endsAt;

  @override
  Widget build(BuildContext context) {
    final left = useCountdown(endsAt);
    final onContainer = context.colorScheme.onPrimaryContainer;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: HomeViewConfig.paddingLarge),
      child: Semantics(
        container: true,
        label: context.localize.solvro_board_term_countdown_semantics(left.inDays, left.hoursOfDay, left.minutesOfHour),
        child: ExcludeSemantics(
          child: Material(
            color: context.colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.how_to_vote_outlined, color: onContainer, semanticLabel: ""),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          context.localize.solvro_board_term_countdown_title,
                          style: context.textTheme.titleMedium?.copyWith(
                            color: onContainer,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    spacing: 8,
                    children: [
                      _CountdownUnit(
                        value: left.inDays,
                        label: context.localize.solvro_board_term_countdown_days(left.inDays),
                      ),
                      _CountdownUnit(value: left.hoursOfDay, label: context.localize.solvro_board_term_countdown_hours),
                      _CountdownUnit(
                        value: left.minutesOfHour,
                        label: context.localize.solvro_board_term_countdown_minutes,
                      ),
                      _CountdownUnit(
                        value: left.secondsOfMinute,
                        label: context.localize.solvro_board_term_countdown_seconds,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CountdownUnit extends StatelessWidget {
  const _CountdownUnit({required this.value, required this.label});

  final int value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        decoration: BoxDecoration(color: context.colorScheme.surface, borderRadius: BorderRadius.circular(8)),
        child: Column(
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value.toString().padLeft(2, "0"),
                style: context.textTheme.headlineMedium?.copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
                maxLines: 1,
              ),
            ),
            Text(
              label,
              style: context.textTheme.bodySmall,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
