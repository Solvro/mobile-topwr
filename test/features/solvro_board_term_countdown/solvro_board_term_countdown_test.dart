import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:flutter_riverpod/misc.dart" show Override;
import "package:flutter_test/flutter_test.dart";
import "package:material_ui/material_ui.dart";
import "package:topwr/config/env.dart";
import "package:topwr/config/localizations_delegates.dart";
import "package:topwr/features/feature_codes/data/feature_codes_repository.dart";
import "package:topwr/features/remote_config/data/models/remote_config.dart";
import "package:topwr/features/remote_config/data/repository/remote_config_repository.dart";
import "package:topwr/features/solvro_board_term_countdown/data/solvro_board_term_end_provider.dart";
import "package:topwr/features/solvro_board_term_countdown/presentation/solvro_board_term_countdown.dart";
import "package:topwr/l10n/app_localizations.dart";

void main() {
  final future = DateTime.now().toUtc().add(const Duration(days: 3, hours: 4, minutes: 5, seconds: 30));

  RemoteConfig config({DateTime? endsAt}) => RemoteConfig(
    cmsReferenceNumber: 1,
    daySwapLookahead: 7,
    translatorReferenceNumber: 1,
    solvroBoardTermEndsAt: endsAt,
  );

  List<Override> overrides({required ISet<String> featureCodes, required RemoteConfig remoteConfig}) => [
    featureCodesRepositoryProvider.overrideWithValue(featureCodes),
    remoteConfigRepositoryProvider.overrideWith((ref) => Future.syncValue(remoteConfig)),
  ];

  group("solvroBoardTermEndProvider", () {
    Future<DateTime?> read({required ISet<String> featureCodes, required RemoteConfig remoteConfig}) async {
      final container = ProviderContainer(
        overrides: overrides(featureCodes: featureCodes, remoteConfig: remoteConfig),
      );
      addTearDown(container.dispose);
      container.listen(solvroBoardTermEndProvider, (_, _) {});
      await container.read(remoteConfigRepositoryProvider.future);
      return container.read(solvroBoardTermEndProvider);
    }

    test("returns the local end date when the feature code is unlocked", () async {
      final endsAt = await read(
        featureCodes: ISetConst({Env.solvroBoardTermFeatureCode}),
        remoteConfig: config(endsAt: future),
      );

      expect(endsAt, future.toLocal());
      expect(endsAt!.isUtc, isFalse);
    });

    test("returns null when only other feature codes are unlocked", () async {
      final endsAt = await read(
        featureCodes: ISetConst({Env.activityDaysFeatureCode}),
        remoteConfig: config(endsAt: future),
      );

      expect(endsAt, isNull);
    });

    test("returns null when the backend has no end date", () async {
      final endsAt = await read(featureCodes: ISetConst({Env.solvroBoardTermFeatureCode}), remoteConfig: config());

      expect(endsAt, isNull);
    });

    test("returns null when the term has already ended", () async {
      final endsAt = await read(
        featureCodes: ISetConst({Env.solvroBoardTermFeatureCode}),
        remoteConfig: config(endsAt: DateTime.now().subtract(const Duration(minutes: 1))),
      );

      expect(endsAt, isNull);
    });
  });

  group("SolvroBoardTermCountdown", () {
    Future<void> pump(WidgetTester tester, {required ISet<String> featureCodes}) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: overrides(
            featureCodes: featureCodes,
            remoteConfig: config(endsAt: future),
          ),
          child: const MaterialApp(
            locale: Locale("pl"),
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(body: SolvroBoardTermCountdown()),
          ),
        ),
      );
      await tester.pump();
    }

    testWidgets("shows the countdown when the feature code is unlocked", (tester) async {
      await pump(tester, featureCodes: ISetConst({Env.solvroBoardTermFeatureCode}));

      expect(find.text("Do końca kadencji zarządu Solvro"), findsOneWidget);
      expect(find.text("03"), findsOneWidget);
      expect(find.text("dni"), findsOneWidget);
      expect(find.text("04"), findsOneWidget);
      expect(find.text("godz."), findsOneWidget);
      expect(find.text("05"), findsOneWidget);
      expect(find.text("min"), findsOneWidget);
      expect(find.text("sek."), findsOneWidget);
      expect(find.bySemanticsLabel("Do końca kadencji zarządu Solvro: 3 dni, 4 godziny i 5 minut"), findsOneWidget);

      await tester.pump(const Duration(seconds: 2));
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets("is hidden when the feature code is locked", (tester) async {
      await pump(tester, featureCodes: const ISetConst({}));

      expect(find.text("Do końca kadencji zarządu Solvro"), findsNothing);
      expect(find.byType(SolvroBoardTermCountdownCard), findsNothing);
    });
  });

  testWidgets("the card fits on a narrow screen with large text", (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale("pl"),
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MediaQuery(
          data: const MediaQueryData(size: Size(320, 640), textScaler: TextScaler.linear(1.6)),
          child: Scaffold(body: SolvroBoardTermCountdownCard(endsAt: DateTime.now().add(const Duration(days: 365)))),
        ),
      ),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
