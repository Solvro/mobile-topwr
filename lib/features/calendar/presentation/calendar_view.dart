import "dart:async";

import "package:auto_route/auto_route.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:material_ui/material_ui.dart";
import "package:sliver_tools/sliver_tools.dart";

import "../../../config/ui_config.dart";
import "../../../utils/context_extensions.dart";
import "../../../widgets/horizontal_symmetric_safe_area.dart";
import "../../../widgets/my_error_widget.dart";
import "../../../widgets/search_box_app_bar.dart";
import "../../../widgets/search_not_found.dart";
import "../../academic_calendar/widgets/academic_schedule_link.dart";
import "../../analytics/data/clarity.dart";
import "../../analytics/data/clarity_events.dart";
import "../../departments/departments_view/widgets/departments_view_loading.dart";
import "../../remote_config/data/repository/remote_config_repository.dart";
import "../bussiness/calendar_search_controller.dart";
import "../bussiness/get_events_per_days_use_case.dart";
import "../bussiness/models.dart";
import "../utils/calendar_view_extension.dart";
import "widgets/calendar_day_section.dart";
import "widgets/calendar_header_delegate.dart";

@RoutePage()
class CalendarView extends ConsumerWidget {
  const CalendarView({super.key, @QueryParam("q") this.query});

  final String? query;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final killSwitchEnabled = ref.watch(remoteConfigRepositoryProvider).value?.killswitchOfDoomAndDespair ?? false;
    if (query != null && query!.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(searchCalendarControllerProvider.notifier).onTextChanged(query!);
      });
    }

    return HorizontalSymmetricSafeAreaScaffold(
      appBar: SearchBoxAppBar(
        primary: true,
        addLeadingPopButton: true,
        context,
        initialQuery: query,
        title: context.localize.calendar,
        onQueryChanged: ref.watch(searchCalendarControllerProvider.notifier).onTextChanged,
        onSearchBoxTap: () {
          unawaited(ref.trackEvent(ClarityEvents.searchCalendar));
        },
      ),
      body: killSwitchEnabled ? const Center(child: AcademicScheduleLink()) : const _CalendarViewConsumer(),
    );
  }
}

class _CalendarViewConsumer extends ConsumerWidget {
  const _CalendarViewConsumer();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final calendarList = ref.watch(getEventsPerDaysUseCaseProvider);

    return switch (calendarList) {
      AsyncError(:final error, :final stackTrace) => MyErrorWidget(error, stackTrace: stackTrace),
      AsyncValue(:final value) when value != null => _CalendarViewContent(calendarData: value),
      _ => const Padding(padding: GuideViewConfig.gridPadding, child: DepartmentsViewLoading()),
    };
  }
}

class _CalendarViewContent extends StatelessWidget {
  const _CalendarViewContent({required this.calendarData});

  final IList<CalendarYearEvents> calendarData;

  @override
  Widget build(BuildContext context) {
    if (calendarData.isEmpty) {
      return SearchNotFound(message: context.localize.calendar_events_not_found);
    }

    final slivers = calendarData
        .map(
          (yearModel) => yearModel.events.map((monthModel) {
            final eventWidgets = monthModel.events
                .map(
                  (dayModel) => CalendarDaySection(
                    day: dayModel.day,
                    events: dayModel.events.toIList(),
                    weekday: dayModel.weekday,
                    isToday: dayModel.isToday,
                  ),
                )
                .toList();

            return MultiSliver(
              pushPinnedChildren: true,
              children: [
                SliverPersistentHeader(
                  pinned: true,
                  delegate: CalendarHeaderDelegate(
                    text: "${monthModel.month.monthToString(context)} ${yearModel.year}",
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HomeViewConfig.paddingLarge,
                    vertical: HomeViewConfig.paddingSmall,
                  ),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      return eventWidgets[index];
                    }, childCount: eventWidgets.length),
                  ),
                ),
              ],
            );
          }),
        )
        .expand((e) => e)
        .toList();

    return CustomScrollView(key: MyAppConfig.verticalScrollableKey, slivers: slivers);
  }
}
