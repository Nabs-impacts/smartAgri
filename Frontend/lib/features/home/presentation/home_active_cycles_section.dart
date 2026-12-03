import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/haptics/app_haptics.dart';
import '../../../core/i18n/app_localizations.dart';
import '../../../core/i18n/strings_provider.dart';
import '../../../core/network/api_error_messages.dart';
import '../../../core/network/api_exception.dart';
import '../../../design_system/app_icons.dart';
import '../../../design_system/app_palette.dart';
import '../../../design_system/components/app_card.dart';
import '../../../design_system/components/app_empty_state.dart';
import '../../../design_system/components/app_pressable.dart';
import '../../../design_system/components/app_progress_bar.dart';
import '../../../design_system/components/app_skeleton.dart';
import '../../../design_system/components/app_status_chip.dart';
import '../../../design_system/components/app_text_button.dart';
import '../../../design_system/tokens.dart';
import '../../cycles/presentation/cycle_display.dart';
import '../data/home_providers.dart';
import '../domain/home_overview.dart';

class HomeActiveCyclesSection extends ConsumerWidget {
  const HomeActiveCyclesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations strings = ref.watch(stringsProvider);
    final AsyncValue<List<ActiveCycleOverview>> activeCycles = ref.watch(
      activeCyclesOverviewProvider,
    );
    final List<ActiveCycleOverview> cycles =
        activeCycles.value ?? const <ActiveCycleOverview>[];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(strings.homeActiveCyclesTitle, style: AppTextStyles.title),
        const SizedBox(height: AppSpacing.md),
        if (activeCycles.isLoading && activeCycles.value == null)
          const HomeCyclesSkeleton()
        else if (activeCycles.hasError && activeCycles.value == null)
          AppCard(
            child: Column(
              children: <Widget>[
                Text(
                  activeCycles.error is ApiException
                      ? apiErrorMessage(
                          activeCycles.error! as ApiException,
                          strings,
                        )
                      : strings.errorGeneric,
                  style: AppTextStyles.body,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.sm),
                AppTextButton(
                  key: const Key('home_cycles_retry'),
                  label: strings.retry,
                  onPressed: () => ref.invalidate(activeCyclesOverviewProvider),
                ),
              ],
            ),
          )
        else if (cycles.isEmpty)
          _cyclesEmptyCard(context, strings)
        else
          _cyclesList(context, strings, cycles),
      ],
    );
  }

  Widget _cyclesEmptyCard(BuildContext context, AppLocalizations strings) {
    return AppCard(
      key: const Key('home_cycles_empty'),
      child: AppEmptyState.compact(
        icon: AppIcons.plant,
        message: strings.homeActiveCyclesEmpty,
        actionLabel: strings.homeActiveCyclesSeeFarms,
        actionKey: const Key('home_cycles_farms'),
        onAction: () => context.go('/farms'),
      ),
    );
  }

  Widget _cyclesList(
    BuildContext context,
    AppLocalizations strings,
    List<ActiveCycleOverview> cycles,
  ) {
    final DateTime today = DateTime.now();
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool single = cycles.length == 1;
        final double cardWidth = single
            ? constraints.maxWidth
            : constraints.maxWidth * 0.8;
        return SingleChildScrollView(
          key: const Key('home_active_cycles'),
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              for (int index = 0; index < cycles.length; index++) ...<Widget>[
                SizedBox(
                  width: cardWidth,
                  child: _ActiveCycleCard(
                    cycle: cycles[index],
                    strings: strings,
                    progressText: cycleProgressText(
                      strings,
                      sowingDate: cycles[index].sowingDate,
                      expectedHarvestDate: cycles[index].expectedHarvestDate,
                      today: today,
                    ),
                    fraction: cycleProgressFraction(
                      sowingDate: cycles[index].sowingDate,
                      expectedHarvestDate: cycles[index].expectedHarvestDate,
                      today: today,
                    ),
                    late:
                        cycleProgress(
                          sowingDate: cycles[index].sowingDate,
                          expectedHarvestDate:
                              cycles[index].expectedHarvestDate,
                          today: today,
                        ).kind ==
                        CycleProgressKind.harvestLate,
                    onTap: () =>
                        context.push('/cycles/${cycles[index].cycleId}'),
                  ),
                ),
                if (index < cycles.length - 1)
                  const SizedBox(width: AppSpacing.md),
              ],
            ],
          ),
        );
      },
    );
  }
}

class HomeCyclesSkeleton extends StatelessWidget {
  const HomeCyclesSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final double cardWidth = MediaQuery.sizeOf(context).width * 0.8;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: <Widget>[
          SizedBox(
            width: cardWidth,
            child: const SkeletonCard(
              key: Key('home_cycles_skeleton'),
              height: 196,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          SizedBox(width: cardWidth, child: const SkeletonCard(height: 196)),
        ],
      ),
    );
  }
}

class _ActiveCycleCard extends StatelessWidget {
  const _ActiveCycleCard({
    required this.cycle,
    required this.strings,
    required this.progressText,
    required this.fraction,
    required this.late,
    required this.onTap,
  });

  final ActiveCycleOverview cycle;
  final AppLocalizations strings;
  final String progressText;
  final double fraction;
  final bool late;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppPressable(
      key: Key('home_cycle_${cycle.cycleId}'),
      borderRadius: AppRadii.cardBorder,
      haptics: AppHapticType.tap,
      onTap: onTap,
      child: RepaintBoundary(
        child: AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                cycle.cropName,
                style: AppTextStyles.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                '${cycle.plotName} · ${cycle.farmName}',
                style: AppTextStyles.caption.copyWith(
                  color: context.palette.muted,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: AppSpacing.sm),
              AppStatusChip(
                label: cycleStatusLabel(strings, cycle.status),
                variant: cycleStatusVariant(cycle.status),
              ),
              const SizedBox(height: AppSpacing.md),
              AppProgressBar(
                value: fraction,
                color: late ? context.palette.secondary : null,
                label: progressText,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                progressText,
                style: AppTextStyles.label.copyWith(
                  color: late ? context.palette.secondaryText : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
