import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:material_ui/material_ui.dart";

import "../../../../config/ui_config.dart";
import "../../../../widgets/loading_widgets/shimmer_loading.dart";
import "../../../../widgets/my_cached_image.dart";
import "../../../../widgets/my_error_widget.dart";
import "../../../../widgets/zoomable_images.dart";
import "../../data/repository/image_repository.dart";

class DigitalGuideImage extends ConsumerWidget {
  const DigitalGuideImage({required this.id, this.zoomable = true});

  final int id;
  final bool zoomable;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncImageUrl = ref.watch(imageRepositoryProvider(id));
    return asyncImageUrl.when(
      data: (url) => zoomable ? ZoomableCachedImage(url) : MyCachedImage(url),
      error: (error, stackTrace) => MyErrorWidget(error, stackTrace: stackTrace),
      loading: () => Center(
        child: ShimmeringEffect(child: Container(color: ShimmerLoadingConfig.placeholderColor)),
      ),
    );
  }
}
