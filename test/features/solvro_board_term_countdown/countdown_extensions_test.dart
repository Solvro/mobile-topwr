import "package:flutter_test/flutter_test.dart";
import "package:topwr/features/remote_config/data/models/remote_config.dart";
import "package:topwr/features/solvro_board_term_countdown/utils/countdown_extensions.dart";

void main() {
  group("CountdownDurationX", () {
    test("splits a duration into days, hours, minutes and seconds", () {
      const left = Duration(days: 123, hours: 4, minutes: 5, seconds: 6);

      expect(left.inDays, 123);
      expect(left.hoursOfDay, 4);
      expect(left.minutesOfHour, 5);
      expect(left.secondsOfMinute, 6);
    });

    test("counts down to a deadline given in another time zone", () {
      final left = DateTime.parse(
        "2027-03-31T21:59:59.000+00:00",
      ).difference(DateTime.parse("2027-03-30T23:59:58.000+02:00"));

      expect(left.inDays, 1);
      expect(left.hoursOfDay, 0);
      expect(left.minutesOfHour, 0);
      expect(left.secondsOfMinute, 1);
    });
  });

  group("solvroBoardTermEnd", () {
    final now = DateTime.utc(2026, 11, 29);
    final future = DateTime.utc(2027, 3, 31, 21, 59, 59);
    RemoteConfig config({DateTime? endsAt}) => RemoteConfig(
      cmsReferenceNumber: 1,
      daySwapLookahead: 7,
      translatorReferenceNumber: 1,
      solvroBoardTermEndsAt: endsAt,
    );

    test("returns the end date when the flag is on and the date is in the future", () {
      expect(config(endsAt: future).solvroBoardTermEnd(enabled: true, now: now), future.toLocal());
    });

    test("returns null when the feature flag is off", () {
      expect(config(endsAt: future).solvroBoardTermEnd(enabled: false, now: now), isNull);
    });

    test("returns null when the end date is missing", () {
      expect(config().solvroBoardTermEnd(enabled: true, now: now), isNull);
    });

    test("returns null when the term has already ended", () {
      expect(config(endsAt: DateTime.utc(2026, 6, 30)).solvroBoardTermEnd(enabled: true, now: now), isNull);
    });
  });
}
