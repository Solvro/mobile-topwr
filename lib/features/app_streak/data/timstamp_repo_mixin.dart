import "package:flutter/foundation.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";

import "../../../config/shared_prefs.dart";
import "../../../utils/timestamp.dart";

// Resuable mixin for creating different timestamp repositories
// ignore: invalid_use_of_internal_member, caused by migration to riverpod 3.x
mixin TimestampRepository on $AsyncNotifier<Timestamp> {
  @protected
  String get storeKey;

  Future<Timestamp> getStamp() async {
    final prefs = await ref.watch(sharedPreferencesSingletonProvider.future);
    final stamp = prefs.getString(storeKey);
    if (stamp == null) {
      await resetStamp();
      return Timestamp.now();
    }
    return Timestamp.tryParse(stamp);
  }

  Future<void> resetStamp() async {
    final now = Timestamp.now();
    final prefs = await ref.read(sharedPreferencesSingletonProvider.future);
    await prefs.setString(storeKey, now.serializeUTC());
  }
}
