import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:material_ui/material_ui.dart";

import "../../../../hooks/use_effect_on_init.dart";
import "../../../../utils/unwaited_microtask.dart";
import "../bussiness/flush_cache_use_cases.dart";

class FlushTranslationsCacheRemotelyWidget extends HookConsumerWidget {
  const FlushTranslationsCacheRemotelyWidget({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    useEffectOnInit(() {
      unwaitedMicrotask(() => ref.flushTranslationsCacheIfNeededFromRemote(context));
      return null;
    });
    return child;
  }
}
