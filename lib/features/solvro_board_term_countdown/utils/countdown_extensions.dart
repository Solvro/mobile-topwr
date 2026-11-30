import "../../remote_config/data/models/remote_config.dart";

extension CountdownDurationX on Duration {
  int get hoursOfDay => inHours.remainder(Duration.hoursPerDay);
  int get minutesOfHour => inMinutes.remainder(Duration.minutesPerHour);
  int get secondsOfMinute => inSeconds.remainder(Duration.secondsPerMinute);
}

extension SolvroBoardTermEndX on RemoteConfig {
  DateTime? solvroBoardTermEnd({required bool enabled, DateTime? now}) {
    final endsAt = solvroBoardTermEndsAt;
    if (!enabled || endsAt == null) return null;
    return endsAt.isAfter(now ?? DateTime.now()) ? endsAt.toLocal() : null;
  }
}
