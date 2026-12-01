import "dart:async";

import "package:firebase_messaging/firebase_messaging.dart";
import "package:flutter/foundation.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../api_base_rest/client/dio_client.dart";
import "../config/env.dart";
import "../features/remote_config/data/repository/remote_config_repository.dart";
import "get_device_id.dart";

extension RefIntervalRefreshX on Ref {
  void setRefresh(Duration interval) {
    final timer = Timer(interval, () {
      if (mounted) invalidateSelf();
    });
    onDispose(timer.cancel);
  }
}

extension RefRegisterForNotificationsX on Ref {
  Future<String?> _getTokenSafe() async {
    try {
      // getToken is deprecated in firebase_messaging 17 in favour of register()/onRegistered, but those return
      // a Firebase Installation ID instead of an FCM token; the SKS backend still sends by FCM token.
      // ignore: deprecated_member_use
      return await FirebaseMessaging.instance.getToken(vapidKey: kIsWeb ? Env.vapidWebPubKey : null);
    } on Exception {
      return null;
    }
  }

  Future<({String? deviceKey})> registerForNotifications() async {
    final client = read(restClientProvider);
    final remoteConfig = await read(remoteConfigRepositoryProvider.future);
    final sksUrl = remoteConfig.sksMicroserviceUrl ?? Env.sksUrl;
    final url = "$sksUrl/api/v1/device/registration-token";
    final deviceKey = await read(getDeviceIdProvider.future);
    final registrationToken = await _getTokenSafe();
    if (deviceKey == null || registrationToken == null) {
      return (deviceKey: deviceKey);
    }
    await client.put<Map<String, dynamic>>(url, data: {"deviceKey": deviceKey, "registrationToken": registrationToken});
    return (deviceKey: deviceKey);
  }
}
