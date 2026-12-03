import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/i18n/app_localizations.dart';
import '../../../core/i18n/strings_provider.dart';
import '../../../core/network/api_error_messages.dart';
import '../../../core/network/api_exception.dart';
import '../../../design_system/app_icons.dart';
import '../../../design_system/components/app_card.dart';
import '../../../design_system/components/app_empty_state.dart';
import '../../../design_system/components/app_skeleton.dart';
import '../../../design_system/components/app_staggered_entrance.dart';
import '../../../design_system/components/app_text_button.dart';
import '../../../design_system/tokens.dart';
import '../../diagnostics/data/diagnostics_history_provider.dart';
import '../../diagnostics/domain/diagnostic_summary.dart';
import '../../diagnostics/presentation/diagnostic_row.dart';

class HomeLatestDiagnosticsSection extends ConsumerWidget {
  const HomeLatestDiagnosticsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations strings = ref.watch(stringsProvider);
    final AsyncValue<DiagnosticsHistoryState> diagnostics = ref.watch(
      diagnosticsHistoryProvider,
    );
    final List<DiagnosticSummary> items =
        diagnostics.value?.items ?? const <DiagnosticSummary>[];
    if (diagnostics.isLoading && diagnostics.value == null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(strings.diagnosticsLatestTitle, style: AppTextStyles.title),
          const SizedBox(height: AppSpacing.md),
          const SkeletonList(count: 2, keyPrefix: 'home_diagnostics_skeleton'),
        ],
      );
    }
    if (diagnostics.hasError && diagnostics.value == null) {
      final Object error = diagnostics.error!;
      final bool networkError = error is ApiException && error.isNetwork;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(strings.diagnosticsLatestTitle, style: AppTextStyles.title),
          const SizedBox(height: AppSpacing.md),
          AppCard(
            child: networkError
                ? AppEmptyState.compact(
                    key: const Key('home_diagnostics_offline'),
                    icon: AppIcons.offline,
                    message: strings.diagnosticsOfflineHint,
                    actionLabel: strings.retry,
                    actionKey: const Key('home_diagnostics_retry'),
                    onAction: () =>
                        ref.read(diagnosticsHistoryProvider.notifier).refresh(),
                  )
                : Column(
                    children: <Widget>[
                      Text(
                        error is ApiException
                            ? apiErrorMessage(error, strings)
                            : strings.errorGeneric,
                        style: AppTextStyles.body,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      AppTextButton(
                        key: const Key('home_diagnostics_retry'),
                        label: strings.retry,
                        onPressed: () => ref
                            .read(diagnosticsHistoryProvider.notifier)
                            .refresh(),
                      ),
                    ],
                  ),
          ),
        ],
      );
    }
    if (items.isEmpty) {
      return const SizedBox.shrink(key: Key('home_diagnostics_absent'));
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                strings.diagnosticsLatestTitle,
                style: AppTextStyles.title,
              ),
            ),
            AppTextButton(
              key: const Key('home_diagnostics_see_all'),
              label: strings.diagnosticsHistorySeeAll,
              onPressed: () => context.push('/diagnostics'),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        AppStaggeredEntrance(
          key: const Key('home_diagnostics'),
          children: <Widget>[
            for (final DiagnosticSummary summary in items.take(2))
              DiagnosticRow(summary: summary),
          ],
        ),
      ],
    );
  }
}
