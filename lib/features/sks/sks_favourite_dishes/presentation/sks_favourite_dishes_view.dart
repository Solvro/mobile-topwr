import "dart:async";

import "package:auto_route/auto_route.dart";
import "package:collection/collection.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:material_ui/material_ui.dart";
import "package:sliver_tools/sliver_tools.dart";

import "../../../../config/ui_config.dart";
import "../../../../services/haptics/app_haptics.dart";
import "../../../../theme/app_theme.dart";
import "../../../../utils/context_extensions.dart";
import "../../../../widgets/horizontal_symmetric_safe_area.dart";
import "../../../../widgets/my_error_widget.dart";
import "../../../../widgets/search_box_app_bar.dart";
import "../../../analytics/data/clarity.dart";
import "../../../analytics/data/clarity_events.dart";
import "../../sks_menu/data/models/dish_category_enum.dart";
import "../../sks_menu/presentation/widgets/sks_menu_tiles.dart";
import "../data/repository/sks_favourite_dishes_repository.dart";
import "../utils/toast_on_dish_tap.dart";
import "sks_favourite_dishes_controller.dart";
import "widgets/empty_subscribed_dishes_placeholder.dart";
import "widgets/sks_favourite_dishes_info_dialog.dart";
import "widgets/sks_favourite_dishes_loading.dart";
import "widgets/sliver_sticky_header.dart";

@RoutePage()
class SksFavouriteDishesView extends ConsumerWidget {
  const SksFavouriteDishesView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncData = ref.watch(sksFavouriteDishesRepositoryProvider);
    return HorizontalSymmetricSafeAreaScaffold(
      appBar: SearchBoxAppBar(
        context,
        addLeadingPopButton: true,
        title: context.localize.sks_favourite_dishes,
        onQueryChanged: ref.watch(sksFavouriteDishesControllerProvider.notifier).onTextChanged,
        actions: (asyncData.asData?.value.values.any((entry) => entry.isSubscribed) ?? false)
            ? [
                IconButton(
                  icon: Icon(
                    Icons.info_outline,
                    semanticLabel: context.localize.sks_favourite_dishes_how_it_works_question,
                  ),
                  tooltip: context.localize.sks_favourite_dishes_how_it_works_question,
                  onPressed: AppHaptics.wrapperLight(() async {
                    await showDialog<void>(
                      context: context,
                      builder: (context) => const SksFavouriteDishesInfoDialog(),
                    );
                  }),
                ),
              ]
            : [],
        onSearchBoxTap: () {
          unawaited(ref.trackEvent(ClarityEvents.searchSksMenu));
        },
        primary: true,
      ),
      body: switch (asyncData) {
        AsyncError(:final error, :final stackTrace) => MyErrorWidget(error, stackTrace: stackTrace),
        AsyncData() => const _SksFavouriteDishesView(),
        _ => const SksFavouriteDishesViewLoading(),
      },
    );
  }
}

class _SksFavouriteDishesView extends ConsumerWidget {
  const _SksFavouriteDishesView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final subscribedDishes = ref.watch(subscribedDishesProvider);
    final unsubscribedDishes = ref.watch(unsubscribedDishesProvider);

    final categoriesWithDishes = unsubscribedDishes
        .map((dish) => dish.category)
        .toISet()
        .sorted((e1, e2) => e1.index.compareTo(e2.index))
        .map(
          (category) => (category: category, dishes: unsubscribedDishes.where((e) => e.category == category).toList()),
        )
        .toList();

    final isSearchTextEmpty = ref.watch(sksFavouriteDishesControllerProvider).isEmpty;

    return CustomScrollView(
      key: const PageStorageKey("SksFavouriteDishesListView"),
      slivers: [
        MultiSliver(
          pushPinnedChildren: true,
          children: [
            SliverStickyHeader(
              child: Container(
                color: context.colorScheme.surface,
                padding: const EdgeInsets.all(SksMenuConfig.paddingLarge),
                child: Text(context.localize.sks_favourite_dishes_subscribed, style: context.textTheme.headlineMedium),
              ),
            ),
            if (subscribedDishes.isEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(SksMenuConfig.paddingLarge),
                  child: isSearchTextEmpty
                      ? EmptySubscribedDishesPlaceholder()
                      : Text(context.localize.sks_favourite_dishes_not_found, textAlign: TextAlign.center),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: SksMenuConfig.paddingLarge),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final dish = subscribedDishes[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: SksMenuConfig.paddingMedium),
                      child: SksMenuDishDetailsTile(
                        dish: dish,
                        isSubscribed: true,
                        onTap: (dishId) async {
                          await toastOnDishTap(dishId: dishId, ref: ref, context: context, subscribe: false);
                        },
                        onDoubleTap: (dishId) =>
                            toastOnDishTap(dishId: dishId, ref: ref, context: context, subscribe: false),
                      ),
                    );
                  }, childCount: subscribedDishes.length),
                ),
              ),
          ],
        ),

        MultiSliver(
          pushPinnedChildren: true,
          children: [
            SliverStickyHeader(
              child: Container(
                color: context.colorScheme.surface,
                padding: const EdgeInsets.all(SksMenuConfig.paddingLarge),
                child: Text(context.localize.sks_favourite_dishes_remaining, style: context.textTheme.headlineMedium),
              ),
            ),
            if (unsubscribedDishes.isEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(SksMenuConfig.paddingLarge),
                  child: isSearchTextEmpty
                      ? Text(context.localize.sks_favourite_dishes_no_dishes_in_menu)
                      : Text(context.localize.sks_favourite_dishes_not_found, textAlign: TextAlign.center),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: SksMenuConfig.paddingLarge),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final categoryData = categoriesWithDishes[index];
                    return SksMenuTile(
                      padding: index == 0 ? EdgeInsets.zero : const EdgeInsets.only(top: SksMenuConfig.paddingLarge),
                      title: categoryData.category.getLocalizedName(context),
                      dishes: categoryData.dishes,
                      onDishTap: (dishId) =>
                          toastOnDishTap(dishId: dishId, ref: ref, context: context, subscribe: true),
                      onDoubleTap: (dishId) =>
                          toastOnDishTap(dishId: dishId, ref: ref, context: context, subscribe: true),
                    );
                  }, childCount: categoriesWithDishes.length),
                ),
              ),
          ],
        ),
        const SliverPadding(padding: EdgeInsets.only(bottom: SksMenuConfig.paddingLarge)),
      ],
    );
  }
}
