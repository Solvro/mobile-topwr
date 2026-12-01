import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:shared_preferences/shared_preferences.dart";

import "../../../../config/shared_prefs.dart";

// ignore: invalid_use_of_internal_member, caused by migration to riverpod 3.x
mixin LocalCacheRefNumberRepositoryMixin on $AsyncNotifier<int?> {
  String get prefsKEY;

  Future<SharedPreferences> get _sharedPrefs async => ref.watch(sharedPreferencesSingletonProvider.future);

  FutureOr<int?> build() async {
    return (await _sharedPrefs).getInt(prefsKEY);
  }

  Future<void> saveNumber(int number) async {
    await (await _sharedPrefs).setInt(prefsKEY, number);
    if (!ref.mounted) return;
    state = AsyncValue.data(number);
  }
}
