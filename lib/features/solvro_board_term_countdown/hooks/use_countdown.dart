import "dart:async";

import "package:flutter_hooks/flutter_hooks.dart";

Duration useCountdown(DateTime endsAt) {
  final now = useState(DateTime.now());

  useEffect(() {
    final timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      now.value = DateTime.now();
      if (!endsAt.isAfter(now.value)) timer.cancel();
    });
    return timer.cancel;
  }, [endsAt]);

  final left = endsAt.difference(now.value);
  return left.isNegative ? Duration.zero : left;
}
