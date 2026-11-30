import "package:riverpod_annotation/riverpod_annotation.dart";

import "../../../config/env.dart";
import "../../feature_codes/data/feature_codes_repository.dart";
import "../../remote_config/data/repository/remote_config_repository.dart";
import "../utils/countdown_extensions.dart";

part "solvro_board_term_end_provider.g.dart";

@riverpod
DateTime? solvroBoardTermEnd(Ref ref) {
  final enabled = ref.watch(featureCodesRepositoryProvider).contains(Env.solvroBoardTermFeatureCode);
  return ref.watch(remoteConfigRepositoryProvider).value?.solvroBoardTermEnd(enabled: enabled);
}
