import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/haptics/app_haptics.dart';
import '../../../core/i18n/app_localizations.dart';
import '../../../core/i18n/strings_provider.dart';
import '../../../design_system/app_palette.dart';
import '../../../design_system/components/app_count_up.dart';
import '../../../design_system/components/app_pressable.dart';
import '../../../design_system/tokens.dart';
import '../../profile/data/me_repository.dart';

class HomeDiagnosticCard extends ConsumerWidget {
  const HomeDiagnosticCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations strings = ref.watch(stringsProvider);
    final Quota? quota = ref.watch(
      meProvider.select((AsyncValue<MeData?> value) {
        final MeData? me = value.value;
        if (me == null) {
          return null;
        }
        for (final Quota quota in me.quotas) {
          if (quota.metric == 'diagnostics_per_month') {
            return quota;
          }
        }
        return null;
      }),
    );
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: context.palette.primary,
        borderRadius: AppRadii.cardBorder,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            strings.homeDiagnosticCardTitle,
            style: AppTextStyles.title.copyWith(
              color: context.palette.onPrimary,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            strings.homeDiagnosticCardBody,
            style: AppTextStyles.body.copyWith(
              color: context.palette.onPrimary,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          SizedBox(
            width: double.infinity,
            child: Material(
              color: context.palette.onPrimary,
              shape: const RoundedRectangleBorder(
                borderRadius: AppRadii.pillBorder,
              ),
              clipBehavior: Clip.antiAlias,
              child: AppPressable(
                key: const Key('home_diagnostic'),
                borderRadius: AppRadii.pillBorder,
                haptics: AppHapticType.confirm,
                semanticLabel: strings.homeDiagnosticAction,
                onTap: () => context.push('/diagnostic/new'),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    minHeight: AppSizes.buttonCompact,
                  ),
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                        vertical: AppSpacing.md,
                      ),
                      child: Text(
                        strings.homeDiagnosticAction,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.label.copyWith(
                          color: context.palette.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          if (quota != null) ...<Widget>[
            const SizedBox(height: AppSpacing.md),
            _quotaLine(context, strings, quota),
          ],
        ],
      ),
    );
  }
}

Widget _quotaLine(BuildContext context, AppLocalizations strings, Quota quota) {
  final Color color = context.palette.onPrimary;
  if (quota.isUnlimited) {
    return Text(
      strings.homeDiagnosticUnlimited,
      key: const Key('home_diagnostic_quota'),
      style: AppTextStyles.caption.copyWith(color: color),
    );
  }
  final int remaining = quota.remaining < 0 ? 0 : quota.remaining;
  return Semantics(
    label: strings.homeDiagnosticRemaining(remaining),
    child: ExcludeSemantics(
      child: Wrap(
        key: const Key('home_diagnostic_quota'),
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: AppSpacing.xs,
        children: <Widget>[
          Text(
            strings.homeDiagnosticRemainingPrefix,
            style: AppTextStyles.caption.copyWith(color: color),
          ),
          AppCountUp(
            value: remaining,
            format: (num value) => value.round().toString(),
            style: AppTextStyles.label.copyWith(
              color: color,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            strings.homeDiagnosticRemainingSuffix(remaining),
            style: AppTextStyles.caption.copyWith(color: color),
          ),
        ],
      ),
    ),
  );
}
