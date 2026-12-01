import "package:flutter_map/flutter_map.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:material_ui/material_ui.dart";

import "../../../config/map_view_config.dart";
import "../../../services/haptics/app_haptics.dart";
import "../../../utils/launch_url_util.dart";

/// legal requirements for using OpenStreetMap
class OpenMapAtrribution extends ConsumerWidget {
  const OpenMapAtrribution({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return RichAttributionWidget(
      attributions: [
        TextSourceAttribution(
          OpenStreetMapConfig.attribution,
          onTap: AppHaptics.wrapperLight(() => ref.launch(OpenStreetMapConfig.copyright)),
        ),
      ],
    );
  }
}
