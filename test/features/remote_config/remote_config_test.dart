import "package:flutter_test/flutter_test.dart";

import "package:topwr/features/remote_config/data/models/remote_config.dart";
import "package:topwr/features/remote_config/data/models/remote_config_response.dart";

void main() {
  test("parses the backend kill switch", () {
    final config = RemoteConfig.fromJson({
      "cmsReferenceNumber": 1,
      "daySwapLookahead": 7,
      "translatorReferenceNumber": 1,
      "killswitchOfDoomAndDespair": true,
    });

    expect(config.killswitchOfDoomAndDespair, isTrue);
  });

  test("parses the Solvro board term end from the production response", () {
    final config = RemoteConfigResponse.fromJson({
      "data": {
        "id": 1,
        "cmsReferenceNumber": 301,
        "createdAt": "2026-03-06T20:12:43.427+00:00",
        "updatedAt": "2026-11-05T12:51:28.124+00:00",
        "daySwapLookahead": 7,
        "translatorReferenceNumber": 1,
        "sksMicroserviceUrl": "https://sks-api.topwr.solvro.pl/",
        "parkingMicroserviceUrl": "https://parking-api.topwr.solvro.pl/",
        "boothsApiBaseUrl": "https://booths-api.topwr.solvro.pl/api/v1",
        "boothsEnabled": true,
        "killswitchOfDoomAndDespair": false,
        "solvroBoardTermEndsAt": "2027-03-31T21:59:59.000+00:00",
      },
    }).data;

    expect(config.solvroBoardTermEndsAt, DateTime.utc(2027, 3, 31, 21, 59, 59));
    expect(config.solvroBoardTermEndsAt!.isUtc, isTrue);
  });

  test("defaults the Solvro board term end to null", () {
    final config = RemoteConfig.fromJson({
      "cmsReferenceNumber": 1,
      "daySwapLookahead": 7,
      "translatorReferenceNumber": 1,
    });

    expect(config.solvroBoardTermEndsAt, isNull);
  });
}
