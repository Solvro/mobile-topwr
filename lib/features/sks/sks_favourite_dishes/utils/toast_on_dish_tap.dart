import "dart:async";

import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:fluttertoast/fluttertoast.dart";
import "package:material_ui/material_ui.dart";

import "../../../../firebase_init.dart" show requestFCMPermission;
import "../../../../theme/colors.dart";
import "../../../../utils/context_extensions.dart";
import "../../../analytics/data/clarity.dart";
import "../../../analytics/data/clarity_events.dart";
import "../data/repository/sks_favourite_dishes_repository.dart";

Future<void> toastOnDishTap({
  required String dishId,
  required WidgetRef ref,
  required BuildContext context,
  required bool subscribe,
}) async {
  await requestFCMPermission();

  final success = await ref
      .read(sksFavouriteDishesRepositoryProvider.notifier)
      .toggleDishSubscription(dishId, isSubscribed: subscribe);

  if (success) {
    unawaited(ref.trackEvent(subscribe ? ClarityEvents.subscribeSksMeal : ClarityEvents.unsubscribeSksMeal));
  }

  if (!success && context.mounted) {
    await Fluttertoast.showToast(
      msg: context.localize.sks_favourite_dishes_couldnt_update,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: ColorsConsts.orangePomegranade,
      textColor: ColorsConsts.greyLight,
    );
  }
}
