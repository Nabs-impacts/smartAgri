import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/haptics/app_haptics.dart';
import '../../../core/i18n/app_localizations.dart';
import '../../../core/i18n/strings_provider.dart';
import '../../../design_system/app_palette.dart';
import '../../../design_system/components/app_card.dart';
import '../../../design_system/components/app_pressable.dart';
import '../../../design_system/components/app_skeleton.dart';
import '../../../design_system/components/app_staggered_entrance.dart';
import '../../../design_system/tokens.dart';
import '../../cycles/presentation/cycle_display.dart';
import '../../cycles/presentation/cycle_format.dart';
import '../data/home_providers.dart';
import '../domain/home_overview.dart';

class HomeRecentActivitiesSection extends ConsumerWidget {
  const HomeRecentActivitiesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations strings = ref.watch(stringsProvider);
    final AsyncValue<List<RecentActivityOverview>> activities = ref.watch(
      recentActivitiesProvider,
    );
    final List<RecentActivityOverview> recent =
        activities.value ?? const <RecentActivityOverview>[];
    final bool loading = activities.isLoading && activities.value == null;
    if (!loading && recent.isEmpty) {
      return const SizedBox.shrink(key: Key('home_recent_activities_absent'));
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(strings.homeRecentActivitiesTitle, style: AppTextStyles.title),
        const SizedBox(height: AppSpacing.md),
        if (loading)
          const SkeletonList(count: 2, keyPrefix: 'home_activities_skeleton')
        else
          AppStaggeredEntrance(
            key: const Key('home_recent_activities'),
            spacing: AppSpacing.sm,
            children: <Widget>[
              for (final RecentActivityOverview activity in recent)
                _ActivityRow(
                  activity: activity,
                  strings: strings,
                  onTap: () => context.push('/cycles/${activity.cycleId}'),
                ),
            ],
          ),
      ],
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({
    required this.activity,
    required this.strings,
    required this.onTap,
  });

  final RecentActivityOverview activity;
  final AppLocalizations strings;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppPressable(
      key: Key('home_activity_${activity.activityId}'),
      borderRadius: AppRadii.cardBorder,
      haptics: AppHapticType.tap,
      onTap: onTap,
      child: RepaintBoundary(
        child: AppCard(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: <Widget>[
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: context.palette.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  activityTypeIcon(activity.type),
                  color: context.palette.primary,
                  size: AppSizes.icon,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      activityTypeLabel(strings, activity.type),
                      style: AppTextStyles.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      strings.homeActivityCropPlot(
                        activity.cropName,
                        activity.plotName,
                      ),
                      style: AppTextStyles.caption.copyWith(
                        color: context.palette.muted,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                formatLongDate(strings, activity.performedOn),
                style: AppTextStyles.caption.copyWith(
                  color: context.palette.muted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
