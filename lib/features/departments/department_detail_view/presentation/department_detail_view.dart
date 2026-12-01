import "package:auto_route/auto_route.dart";
import "package:fast_immutable_collections/fast_immutable_collections.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:material_ui/material_ui.dart";

import "../../../../api_base_rest/shared_models/image_data.dart";
import "../../../../config/ui_config.dart";
import "../../../../theme/app_theme.dart";
import "../../../../utils/context_extensions.dart";
import "../../../../utils/determine_contact_icon.dart";
import "../../../../widgets/detail_views/contact_section.dart";
import "../../../../widgets/detail_views/detail_view_app_bar.dart";
import "../../../../widgets/detail_views/logo_only_sliver_header_section.dart";
import "../../../../widgets/horizontal_symmetric_safe_area.dart";
import "../../../../widgets/my_error_widget.dart";
import "../business/department_detail_service.dart";
import "../data/utils/department_details_extension.dart";
import "widgets/fields_of_study_section.dart";
import "widgets/science_clubs_section.dart";
import "widgets/view_loading.dart";

@RoutePage()
class DepartmentDetailView extends ConsumerWidget {
  const DepartmentDetailView({@PathParam("id") required this.id, super.key});
  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(departmentDetailServiceProvider(id));
    return HorizontalSymmetricSafeAreaScaffold(
      appBar: DetailViewAppBar(),
      body: switch (state) {
        AsyncError(:final error, :final stackTrace) => MyErrorWidget(error, stackTrace: stackTrace),
        AsyncValue(:final DepartmentWithSciClubs value) => CustomScrollView(
          slivers: [
            SliverPersistentHeader(
              delegate: LogoOnlySliverHeaderSection(
                activeGradient: value.department.gradient,
                logoImageData: ImageData(url: value.department.logo?.url ?? ""),
              ),
            ),
            SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 8),
                Semantics(
                  header: true,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Focus(
                      autofocus: true,
                      child: Text(
                        value.department.name,
                        style: context.textTheme.headlineMedium?.copyWith(
                          fontSize: context.textScaler.scale(context.textTheme.headlineMedium?.fontSize ?? 24),
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Semantics(
                  label: context.localize.no_address,
                  child: Text(
                    value.department.address3lines,
                    style: context.textTheme.bodyLarge?.copyWith(
                      height: 1.2,
                      fontSize: context.textScaler.scale(context.textTheme.bodyLarge?.fontSize ?? 16),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: DetailViewsConfig.spacerHeight),
                Semantics(
                  label: context.localize.deans_office,
                  child: ContactSection(
                    title: context.localize.deans_office,
                    list: value.department.departmentLinks
                        .map((link) => ContactIconsModel(text: link.name, url: link.url))
                        .toIList(),
                  ),
                ),
                if (value.department.fieldsOfStudy.isNotEmpty)
                  Semantics(
                    label: context.localize.fields_of_study,
                    child: FieldsOfStudySection(fieldsOfStudy: value.department.fieldsOfStudy),
                  ),
                if (value.sciclubs.isNotEmpty)
                  Semantics(label: context.localize.scientific_cirlces, child: DepartmentScienceClubsSection(value)),
                const SizedBox(height: DetailViewsConfig.spacerHeight * 2),
              ]),
            ),
          ],
        ),
        _ => const DepartmentDetailViewLoading(),
      },
    );
  }
}
