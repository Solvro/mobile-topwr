import "dart:io";

import "package:flutter/foundation.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:material_ui/material_ui.dart";

import "android_update.dart";
import "ios_update.dart";

class UpdateDialogWrapper extends ConsumerWidget {
  const UpdateDialogWrapper({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return !kIsWeb && Platform.isAndroid ? AndroidUpdateWidget(child: child) : IosUpdateWidget(child: child);
  }
}
