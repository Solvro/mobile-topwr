import "dart:async";

import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:material_ui/material_ui.dart";

import "../../../config/ui_config.dart";
import "../../../theme/app_theme.dart";
import "../../../widgets/my_expansion_tile.dart";
import "../../../widgets/my_html_widget.dart";
import "../../analytics/data/clarity.dart";
import "../../analytics/data/clarity_events.dart";

class FaqExpansionTile extends ConsumerWidget {
  const FaqExpansionTile({super.key, required this.title, required this.description, this.initiallyExpanded = false});

  final String title;
  final String description;
  final bool initiallyExpanded;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: GuideDetailViewConfig.paddingMedium),
      child: MyExpansionTile(
        key: PageStorageKey(title),
        title: title,
        initiallyExpanded: initiallyExpanded,
        onExpansionChanged: ({bool? expanded}) {
          if (expanded != null) {
            if (expanded) {
              unawaited(ref.trackEvent(ClarityEvents.openFAQQuestion, value: title));
            } else {
              unawaited(ref.trackEvent(ClarityEvents.closeFAQQuestion, value: title));
            }
          }
        },
        children: [
          Focus(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: GuideDetailViewConfig.paddingSmall),
              child: ListTile(
                title: MyHtmlWidget(description, textStyle: context.textTheme.bodyLarge?.copyWith(fontSize: 14)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
