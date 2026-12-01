// ignore_for_file: solvro_config/avoid_hardcoded_color

import "package:material_ui/material_ui.dart";

import "../features/parkings/parking_chart/utils/range_hour_points.dart";
import "../theme/colors.dart";
import "../utils/context_extensions.dart";

abstract class MyAppConfig {
  static const title = "ToPWR";
  static final legalese = "\u{a9} 2024-${DateTime.now().year} Koło Naukowe Solvro, Politechnika Wrocławska";
  static const verticalScrollableKey = Key("vertical_scrollable"); // pls use one per view
}

abstract class ScienceClubConfig {
  static const imagePadding = EdgeInsets.only(top: 8, left: 10, right: 10);
}

abstract class AppWidgetsConfig {
  static const paddingMedium = EdgeInsets.symmetric(horizontal: 16, vertical: 12);
  static const borderRadiusMedium = 8.0;
}

abstract class SplashScreenConfig {
  static const additionalWaitDuration = Duration(seconds: 1);
  static const animationDuration = Duration(milliseconds: 800);
  static const androidSplashSizeInDp = 288.0;
  static const androidNativeSplashColor = Color(0xFFEE6644);
}

abstract class CountdownConfig {
  static const defaultDigit = 0;

  static const digitShadow = [BoxShadow(color: Color(0x66C62D2E), offset: Offset(-1, 1), blurRadius: 4)];

  static const examSessionShadow = [BoxShadow(spreadRadius: 6, blurRadius: 11, color: Color(0x28FA6465))];
}

abstract class DepartmentsConfig {
  static const listSeparatorSize = 16.0;
  static const logoMicroPadding = 10.0;

  static SliverGridDelegateWithMaxCrossAxisExtent departmentsViewGridDelegate(BuildContext context) =>
      SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: context.textScaler.scale(600),
        mainAxisExtent: context.textScaler.scale(92),
        crossAxisSpacing: context.textScaler.scale(16),
        mainAxisSpacing: context.textScaler.scale(16),
      );
}

abstract class DateChipConfig {
  static const dateTimeFormat = "dd.MM.yyyy";
}

abstract class HomeViewConfig {
  static const paddingSmall = 6.0;
  static const paddingMedium = 16.0;
  static const paddingLarge = 24.0;

  static const squareCardTextShadow = [Shadow(color: Color(0x6621334D), blurRadius: 4, offset: Offset(0, 2))];

  static const sksMenuKey = Key("sks_menu");
  static const calendarKey = Key("calendar");
  static const newsListKey = Key("news_list");
  static const activityDaysKey = Key("activity_days");
}

abstract class CalendarConfig {
  static const headerHeight = 56.0;
}

abstract class BigPreviewCardConfig {
  static const cardHeight = 360.0;
  static const cardWidth = 240.0;
  static const defaultCrossAxisForcedSize = 220.0;
}

abstract class SearchBoxConfig {
  static const height = 36.0;
}

abstract class WideTileCardConfig {
  static const basePadding = 16.0;
  static const titlesSpacing = 8.0;
  static const minWidthForExtraPadding = 375;
  static const extraPaddingFactor = 0.33;

  static const imageSize = 92.0;
  static const radius = Radius.circular(8);

  static const defaultActiveShadows = [
    BoxShadow(color: Color.fromRGBO(250, 100, 101, 0.16), blurRadius: 11, spreadRadius: 6),
  ];
}

abstract class ShimmerLoadingConfig {
  static const gradient = LinearGradient(
    colors: [Color(0xFFEBEBF4), Color(0xFFF4F4F4), Color(0xFFEBEBF4)],
    stops: [0.1, 0.3, 0.4],
    begin: Alignment(-1, -0.3),
    end: Alignment(1, 0.3),
  );

  static const placeholderColor = ColorsConsts.whiteSoap;
}

abstract class ShadowConfig {
  static const card = [BoxShadow(color: Color(0x40000000), offset: Offset(0, 4), blurRadius: 4)];

  static const navBar = [BoxShadow(color: Color(0x14000000), blurRadius: 20, offset: Offset(0, -1))];

  static const modalBarrier = Color(0xB3000000);

  static const filterSheet = Color(0x0A000000);
}

abstract class DetailViewsConfig {
  static const imageHeight = 254.0;
  static const double spacerHeight = 16;
}

abstract class DetailViewsHeaderConfig {
  static const double logoSize = 130;
}

abstract class ScienceClubsViewConfig {
  static const source = "manual_entry";
  static const listSeparatorSize = 16.0;
  static const microPadding = 4.0;
  static const smallPadding = 16.0;
  static const mediumPadding = 24.0;

  static const rectangleBorderRadius = 16.0;
  static const buttonBorderRadius = 100.0;

  static const tagsGridDelegate = SliverGridDelegateWithMaxCrossAxisExtent(
    maxCrossAxisExtent: 85,
    mainAxisExtent: 40,
    crossAxisSpacing: 4,
    mainAxisSpacing: 4,
  );
}

abstract class ScienceClubCardConfig {
  static const trailingPadding = 2.0;
}

abstract class ParkingsConfig {
  static const padding = EdgeInsets.only(left: 13, top: 10, bottom: 15, right: 10);
  static const extraIndentPadd = EdgeInsets.only(left: 2, right: 40);
  static const peopleCounterBottomPadding = EdgeInsets.only(bottom: 10);

  static const inactiveOverlayColor = Color.fromRGBO(41, 50, 65, 0.60);
}

abstract class ParkingChartConfig {
  static final showLabels = generateRangeHourPoints(6, 22).toList();
  static const labelFontSize = 16.0;
}

abstract class AboutUsConfig {
  static const defaultLogoUrl = "f0311a7b-8838-4f48-bbcd-9791549012b1.png";
  static const defaultPadding = 16.0;
  static const spacerHeight = 24.0;
  static const borderRadius = 8.0;
  static const iconPadding = 10.0;
  static const photoSize = 92.0;
  static const dialogTitleFontSize = 24.0;
}

abstract class GuideDetailViewConfig {
  static const paddingSmall = 4.0;
  static const paddingMedium = 16.0;
  static const paddingLarge = 32.0;
  static const borderRadius = 8.0;
  static const bottomPadding = 24.0;
}

abstract class GuideViewConfig {
  static const gridPadding = EdgeInsets.only(left: 24, right: 24, bottom: 24);
}

abstract class FilterConfig {
  static const bottomSheetHeightFactor = 0.65;
  static const minimalHeight = 400.0;
  static const absoluteMaximumBottomSheetHeightFactor = 0.9;
  static const searchFilterPadding = 20.0;
  static const paddingMedium = 8.0;
  static const spacingBetweenWidgets = 12.0;
  static final radius = BorderRadius.circular(16);
  static const buttonPadding = EdgeInsets.symmetric(vertical: 10, horizontal: 20);
}

class DialogsConfig {
  static final padding = const EdgeInsets.all(20).copyWith(top: 6);
}

abstract class LottieAnimationConfig {
  static const frameRate = 120.0;
}

abstract class MyTooltipConfig {
  static const borderRadius = 8.0;

  static const defaultActiveShadows = WideTileCardConfig.defaultActiveShadows;
}

abstract class BoothConfig {
  static const tileGradient = LinearGradient(
    colors: [Color.fromRGBO(41, 50, 65, 0.78), Color.fromRGBO(41, 50, 65, 0.46)],
  );

  static const badgeBackground = Color(0xC7FFFFFF);
  static const badgeBorder = Color(0x57FFFFFF);
}

abstract class SksMenuConfig {
  static const bottomPadding = 60.0;
  static const borderRadius = 8.0;
  static const paddingSmall = 8.0;
  static const paddingMedium = 12.0;
  static const paddingLarge = 16.0;
  static const sksDataSource = "https://sks.pwr.edu.pl/menu";
  static const headerHeight = 48.0;
}

abstract class SksConfig {
  static const sizedBoxWidth = 5.0;
  static const radius = 8.0;
  static const innerPadding = EdgeInsets.symmetric(horizontal: 8, vertical: 4);
  static const outerPaddingLarge = EdgeInsets.only(right: 24, bottom: 2);
  static const outerPadding = EdgeInsets.only(right: 12, bottom: 2);
}

abstract class SksChartConfig {
  static const borderDashArray = 4.0;
  static const borderRadius = 16.0;
  static const paddingLarge = 16.0;
  static const paddingMedium = 12.0;
  static const paddingSmall = 8.0;
  static const paddingExtraSmall = 4.0;
  static const legendItemSize = 18.0;
  static const heightSmall = 8.0;
  static const heightMedium = 12.0;
  static const heightLarge = 16.0;
  static const paddingLargeLTR = EdgeInsets.only(
    left: SksChartConfig.paddingLarge,
    top: SksChartConfig.paddingLarge,
    right: SksChartConfig.paddingLarge,
  );
  static const sksChartDataUrl = "https://live.pwr.edu.pl/sks";
  static const sksAddress = "Hoene-Wrońskiego 10";
  static const sksPostalCode = "50-370 Wrocław";
  static const buildingCode = "C-18";
}

abstract class NavigationTabViewConfig {
  static const universalPadding = 12.0;
  static const radius = 8.0;
  static const navIconSize = 30.0;
  static const smallerPadding = 6.0;
  static const tinyPadding = 5.0;

  static const aboutUsKey = Key("aboutUs");
  static const departments = Key("departments");
  static const scienceClubsKey = Key("science_club");
  static const radioLuzKey = Key("radio_luz");
  static const settingsKey = Key("settings");
  static const sksFavouriteDishesKey = Key("sks_favourite_dishes");
}

abstract class DigitalGuideConfig {
  static const symetricalPaddingSmall = EdgeInsets.symmetric(vertical: 4, horizontal: 4);
  static const symetricalPaddingMedium = EdgeInsets.symmetric(vertical: 8, horizontal: 8);
  static const symetricalPaddingBig = EdgeInsets.symmetric(vertical: 24, horizontal: 24);
  static const borderRadiusSmall = 4.0;
  static const borderRadiusMedium = 8.0;
  static const borderRadiusBig = 16.0;
  static const borderRadiusHuge = 32.0;
  static const heightTiny = 4.0;
  static const heightSmall = 8.0;
  static const heightMedium = 16.0;
  static const heightBig = 24.0;
  static const heightHuge = 48.0;
  static const widePaddingMedium = EdgeInsets.symmetric(horizontal: 8);
  static const paddingSmall = 4.0;
  static const mediumButtonPadding = EdgeInsets.symmetric(vertical: 8, horizontal: 14);
  static const paddingMedium = 16.0;
  static const paddingBig = 24.0;
  static const difficultiesCardIconSize = 35.0;
  static const photoRowHeight = 75.0;
  static const bodyFont = 16.0;
  static const headlineFont = 22.0;
  static const accessibleLineHeight = 1.5;

  // Basically there are 4 levels of accessability, but 0 and 1 are shown as the same on digital guide site
  static const accessibilityLevelColors = [
    Color(0xFFB1261E), // 0 == red == unaccessible
    Color(0xFFB1261E), // 1 == red == unaccessible
    Color(0xFFE07E0F), // 2 == orange == partially accessible
    Color(0xFF28BC2F), // 3 == green == accessible
  ];
}

abstract class RadioLuzConfig {
  static const spacingSmall = 4.0;
  static const spacingMedium = 12.0;
  static const paddingSmall = 8.0;
  static const horizontalBasePadding = 16.0;
}

abstract class AlertDialogConfig {
  static const horizontalPadding = 14.0;
  static const verticalPadding = 20.0;
  static const buttonFontSize = 16.0;
}

abstract class ChangelogConfig {
  static const closeButtonKey = Key("close_button");
}
