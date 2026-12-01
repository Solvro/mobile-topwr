import "package:freezed_annotation/freezed_annotation.dart";
import "package:latlong2/latlong.dart";
import "package:material_ui/material_ui.dart";

import "../../../../l10n/app_localizations.dart";
import "../../../map_view/controllers/controllers_set.dart";
import "../api_client/iparking_client.dart";

part "parking.freezed.dart";
part "parking.g.dart";

enum ParkingAccess { all, employees, students }

@freezed
abstract class Parking with _$Parking implements GoogleNavigable {
  @Implements<GoogleNavigable>()
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory Parking({
    required String id,
    required String parkingId,
    @JsonKey(name: "liczba_miejsc") required String numberOfPlaces,
    required String symbol,
    required String? type,
    @JsonKey(name: "nazwa") required String name,
    required String? openHour,
    required String? closeHour,
    required String places,
    required String geoLan,
    required String geoLat,
    required String photo,
    @JsonKey(name: "miniature") String? miniaturePhoto,
    @JsonKey(name: "aktywny") required String active,
    required String showPark,
    required String lp,
    required String address,
    required String trend,
    @JsonKey(defaultValue: ParkingAccess.all) required ParkingAccess access,
  }) = _ParkingPlace;
  const Parking._();

  factory Parking.fromJson(Map<String, dynamic> json) => _$ParkingFromJson(json);

  String get iParkPhotoUrl {
    if (miniaturePhoto != null) {
      if (miniaturePhoto!.trim().startsWith("http")) {
        return miniaturePhoto!.trim();
      }
      return ParkingsConfig.rootUrl + miniaturePhoto!.trim();
    }
    if (photo.trim().startsWith("http")) {
      return photo.trim();
    }
    return ParkingsConfig.rootUrl + photo.trim();
  }

  String get parsedNumberOfPlaces => numberOfPlaces.startsWith("-") ? "0" : numberOfPlaces;

  double get latitude => double.tryParse(geoLat) ?? 0;
  double get longitude => double.tryParse(geoLan) ?? 0;

  @override
  LatLng get location => LatLng(latitude, longitude);

  String get addressFormatted => address.replaceFirst(",", "\n").replaceAll("\n ", "\n");

  static const parkingPrefix = "Parking";
  String get nameNormalized => name.startsWith(parkingPrefix) ? name : "$parkingPrefix $name";

  String get openingHours => "${openHour?.formatIParkingDate ?? "06:00"} - ${closeHour?.formatIParkingDate ?? "22:00"}";

  String accessDescription(AppLocalizations l10n) => switch (access) {
    ParkingAccess.all => l10n.parking_access_all,
    ParkingAccess.employees => l10n.parking_access_employees,
    ParkingAccess.students => l10n.parking_access_students,
  };
}

extension _FormatIParkingDateX on String {
  String get formatIParkingDate {
    return substring(0, length - 3);
  }
}

extension GetTrendArrowX on String {
  IconData get arrowIcon {
    switch (this) {
      case "0":
        return Icons.east;
      case "1":
        return Icons.north_east;
      case "-1":
        return Icons.south_east;
      default:
        return Icons.help_outline;
    }
  }
}
