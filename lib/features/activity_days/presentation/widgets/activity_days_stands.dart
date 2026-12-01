import "package:cupertino_ui/cupertino_ui.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter_hooks/flutter_hooks.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:material_ui/material_ui.dart";

import "../../../../config/ui_config.dart";
import "../../../../services/haptics/app_haptics.dart";
import "../../../../theme/app_theme.dart";
import "../../../../utils/context_extensions.dart";
import "../../../../widgets/my_error_widget.dart";
import "../../../../widgets/wide_tile_card.dart";
import "../../../navigator/utils/navigation_commands.dart";
import "../../../splash_screen/widgets/flutter_splash_screen.dart";
import "../../business/activity_days_stands_use_case.dart";
import "../../data/models/activity_days_stands_response.dart";
import "../../data/repository/activity_days_media_repository.dart";

class ActivityDaysStands extends ConsumerWidget {
  const ActivityDaysStands({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final floors = ref.watch(dasStandsByFloorUseCaseProvider);

    return switch (floors) {
      AsyncError(:final error, :final stackTrace) => MyErrorWidget(error, stackTrace: stackTrace),
      AsyncData(:final value) =>
        value.isEmpty ? Center(child: Text(context.localize.generic_error_message)) : _StandsSection(floors: value),
      _ => const Center(child: CircularProgressIndicator()),
    };
  }
}

class _StandsSection extends HookWidget {
  const _StandsSection({required this.floors});

  final IList<StandsFloor> floors;

  @override
  Widget build(BuildContext context) {
    final selected = useState(floors.first.floor?.id ?? _noFloorKey);

    if (floors.length == 1) {
      return _FloorStands(floor: floors.first);
    }

    final hasSelected = floors.any((floor) => (floor.floor?.id ?? _noFloorKey) == selected.value);
    final activeKey = hasSelected ? selected.value : (floors.first.floor?.id ?? _noFloorKey);

    final current = floors.firstWhere(
      (floor) => (floor.floor?.id ?? _noFloorKey) == activeKey,
      orElse: () => floors.first,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: HomeViewConfig.paddingLarge,
            vertical: HomeViewConfig.paddingMedium,
          ),
          child: CupertinoSlidingSegmentedControl<int>(
            backgroundColor: context.colorScheme.surfaceTint,
            thumbColor: context.colorScheme.primaryContainer,
            groupValue: activeKey,
            onValueChanged: (value) {
              if (value != null) selected.value = value;
            },
            children: {
              for (final floor in floors)
                (floor.floor?.id ?? _noFloorKey): _SegmentLabel(
                  label: floor.floor?.name ?? context.localize.nav_others,
                  isSelected: activeKey == (floor.floor?.id ?? _noFloorKey),
                ),
            },
          ),
        ),
        Expanded(child: _FloorStands(floor: current)),
      ],
    );
  }
}

class _SegmentLabel extends StatelessWidget {
  const _SegmentLabel({required this.label, required this.isSelected});

  final String label;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Center(
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: isSelected
              ? context.textTheme.bodyMedium?.copyWith(color: context.colorScheme.surface)
              : context.textTheme.bodyMedium,
        ),
      ),
    );
  }
}

class _FloorStands extends ConsumerWidget {
  const _FloorStands({required this.floor});

  final StandsFloor floor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(
        horizontal: HomeViewConfig.paddingLarge,
        vertical: HomeViewConfig.paddingSmall,
      ),
      itemCount: floor.stands.length,
      itemBuilder: (context, index) {
        final stand = floor.stands[index];
        final logoKey = stand.logo == null && stand.dasOrganization?.logo == null
            ? stand.dasOrganization?.logoKey
            : null;
        final logo = switch (logoKey) {
          final key? when key.isNotEmpty =>
            ref
                .watch(activityDaysFileImageProvider(key))
                .when(data: (image) => image, loading: () => null, error: (_, _) => null),
          _ => stand.effectiveLogo,
        };
        final failedToLoad = switch (logoKey) {
          final key? when key.isNotEmpty => ref.watch(activityDaysFileImageProvider(key)).hasError,
          _ => false,
        };
        return Padding(
          padding: const EdgeInsets.only(bottom: HomeViewConfig.paddingSmall),
          child: PhotoTrailingWideTileCard(
            context,
            directusPhotoUrl: logo,
            title: stand.number,
            subtitle: stand.effectiveName,
            onTap: () => ref.navigateActivityDaysStand(stand.id),
            boxFit: BoxFit.contain,
            customPlaceholder: failedToLoad
                ? IconButton(
                    icon: Icon(Icons.refresh, semanticLabel: context.localize.refresh),
                    tooltip: context.localize.refresh,
                    onPressed: AppHaptics.wrapperSelection(
                      () => ref.invalidate(activityDaysFileImageProvider(logoKey!)),
                    ),
                  )
                : const FlutterSplashScreen(size: WideTileCardConfig.imageSize),
          ),
        );
      },
    );
  }
}

// key for stands where floorId == null,
// segmented control reserves null for no selection, so
// _noFloorKey is set to -1, which can't collide with positive floorIds
const _noFloorKey = -1;
