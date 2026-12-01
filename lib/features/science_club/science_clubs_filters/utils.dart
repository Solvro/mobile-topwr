import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";

import "filters_controller.dart";

// ignore: invalid_use_of_internal_member, caused by migration to riverpod 3.x
typedef FilterControllerProvider<T> = $NotifierProvider<FilterController<T>, ISet<T>>;

extension WatchSelectContainsX on WidgetRef {
  bool watchContains<T>(FilterControllerProvider<T> selectedProvider, T valueToCheck) =>
      watch(selectedProvider.select((value) => value.contains(valueToCheck)));
}
