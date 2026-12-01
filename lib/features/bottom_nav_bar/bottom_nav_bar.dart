import "dart:async";

import "package:collection/collection.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:material_ui/material_ui.dart";

import "../../config/nav_bar_config.dart";
import "../../config/ui_config.dart";
import "../../services/haptics/app_haptics.dart";
import "../../theme/app_theme.dart";

class BottomNavBar extends ConsumerWidget {
  const BottomNavBar({super.key, required this.activeIndex, required this.onTap});
  final int activeIndex;
  final void Function(int) onTap;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Theme(
      data: Theme.of(context).copyWith(splashColor: Colors.transparent, highlightColor: Colors.transparent),
      child: DecoratedBox(
        decoration: const BoxDecoration(boxShadow: ShadowConfig.navBar),
        child: BottomNavigationBar(
          currentIndex: activeIndex,
          onTap: (indx) {
            unawaited(AppHaptics.selectionClick());
            onTap(indx);
          },
          backgroundColor: context.colorScheme.surfaceTint,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          type: BottomNavigationBarType.fixed,
          items: _NavigationBarItemsList(activeIndex, context),
        ),
      ),
    );
  }
}

class _NavigationBarItemsList extends DelegatingList<BottomNavigationBarItem> {
  _NavigationBarItemsList(int activeIndex, BuildContext context)
    : super(
        NavBarEnum.values
            .mapIndexed(
              (i, e) => BottomNavigationBarItem(
                key: Key(e.name),
                icon: Icon(
                  e.icon,
                  semanticLabel: "",
                  color: i == activeIndex
                      ? context.colorScheme.primary
                      : context.colorScheme.onTertiary.withValues(alpha: .16),
                  size: e.size,
                ),
                label: e.getLabel(context),
              ),
            )
            .toList(),
      );
}
