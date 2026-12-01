import "package:material_ui/material_ui.dart";
import "package:topwr/features/digital_guide/tabs/transportation/presentation/transportation_detail_view.dart";
import "package:widgetbook/widgetbook.dart";

import "../../../../../widgetbook_mocks.dart";

part "transportation_detail_view_mock.stories.g.dart";

class TransportationDetailViewMockStory extends StatelessWidget {
  const TransportationDetailViewMockStory({super.key});

  @override
  Widget build(BuildContext context) {
    return const TransportationDetailView(transportation: mockDigitalGuideTransportationC13, isPublic: true);
  }
}

const meta = Meta(TransportationDetailViewMockStory.new);

final $withMockData = TransportationDetailViewMockStoryStory();
