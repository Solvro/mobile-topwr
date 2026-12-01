import "package:flutter_hooks/flutter_hooks.dart" hide useTabController;
import "package:material_ui/material_ui.dart";

/// Replacement for flutter_hooks' `useTabController`, which still returns the
/// `TabController` from the deprecated `package:flutter/material.dart` and is
/// therefore incompatible with `TabBar`/`TabBarView` from `package:material_ui`.
TabController useTabController({
  required int initialLength,
  Duration? animationDuration = kTabScrollDuration,
  int initialIndex = 0,
}) {
  final vsync = useSingleTickerProvider();
  final controller = useMemoized(
    () => TabController(
      length: initialLength,
      initialIndex: initialIndex,
      animationDuration: animationDuration,
      vsync: vsync,
    ),
  );
  useEffect(() => controller.dispose, [controller]);
  return controller;
}
