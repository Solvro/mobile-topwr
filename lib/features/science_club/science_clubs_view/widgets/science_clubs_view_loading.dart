import "package:material_ui/material_ui.dart";

import "../../../../config/ui_config.dart";
import "../../../../widgets/loading_widgets/specific_imitations/wide_tile_loading.dart";

class ScienceClubsViewLoading extends StatelessWidget {
  const ScienceClubsViewLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: DepartmentsConfig.departmentsViewGridDelegate(context),
      itemBuilder: (context, index) => const WideTileLoading(),
      physics: const NeverScrollableScrollPhysics(),
    );
  }
}
