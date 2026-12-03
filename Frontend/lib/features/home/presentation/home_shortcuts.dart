import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/haptics/app_haptics.dart';
import '../../../core/i18n/app_localizations.dart';
import '../../../core/i18n/strings_provider.dart';
import '../../../design_system/app_icons.dart';
import '../../../design_system/app_palette.dart';
import '../../../design_system/components/app_button.dart';
import '../../../design_system/components/app_card.dart';
import '../../../design_system/components/app_pressable.dart';
import '../../../design_system/tokens.dart';
import '../data/home_providers.dart';
import '../domain/home_overview.dart';

class HomeShortcuts extends ConsumerWidget {
  const HomeShortcuts({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations strings = ref.watch(stringsProvider);
    final List<ActiveCycleOverview> cycles =
        ref.watch(activeCyclesOverviewProvider).value ??
        const <ActiveCycleOverview>[];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(strings.homeShortcutsTitle, style: AppTextStyles.title),
        const SizedBox(height: AppSpacing.md),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: _ShortcutTile(
                key: const Key('home_shortcut_activity'),
                icon: AppIcons.note,
                label: strings.homeShortcutAddActivity,
                onTap: () => _startActivity(context, strings, cycles),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: _ShortcutTile(
                key: const Key('home_shortcut_harvest'),
                icon: AppIcons.harvest,
                label: strings.homeShortcutAddHarvest,
                onTap: () => _startHarvest(context, strings, cycles),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: _ShortcutTile(
                key: const Key('home_shortcut_farm'),
                icon: AppIcons.farm,
                label: strings.homeShortcutNewFarm,
                onTap: () => context.push('/farms/new'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _startActivity(
    BuildContext context,
    AppLocalizations strings,
    List<ActiveCycleOverview> cycles,
  ) {
    if (cycles.isEmpty) {
      _showNoCycleSheet(context, strings);
      return;
    }
    if (cycles.length == 1) {
      context.push('/cycles/${cycles.first.cycleId}/activities/new');
      return;
    }
    _showCyclePicker(
      context,
      strings,
      cycles,
      (String cycleId) => context.push('/cycles/$cycleId/activities/new'),
    );
  }

  void _startHarvest(
    BuildContext context,
    AppLocalizations strings,
    List<ActiveCycleOverview> cycles,
  ) {
    if (cycles.isEmpty) {
      _showNoCycleSheet(context, strings);
      return;
    }
    if (cycles.length == 1) {
      context.push('/cycles/${cycles.first.cycleId}/harvests/new');
      return;
    }
    _showCyclePicker(
      context,
      strings,
      cycles,
      (String cycleId) => context.push('/cycles/$cycleId/harvests/new'),
    );
  }

  void _showNoCycleSheet(BuildContext context, AppLocalizations strings) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (BuildContext sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.xl,
              0,
              AppSpacing.xl,
              AppSpacing.xl,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(
                  strings.homeShortcutNoCycleTitle,
                  style: AppTextStyles.title,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  strings.homeShortcutNoCycleBody,
                  style: AppTextStyles.body,
                ),
                const SizedBox(height: AppSpacing.lg),
                AppButton(
                  key: const Key('home_no_cycle_farms'),
                  label: strings.homeShortcutGoFarms,
                  onPressed: () {
                    Navigator.of(sheetContext).pop();
                    context.go('/farms');
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showCyclePicker(
    BuildContext context,
    AppLocalizations strings,
    List<ActiveCycleOverview> cycles,
    ValueChanged<String> onSelected,
  ) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (BuildContext sheetContext) {
        return SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.7,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.xl,
                    0,
                    AppSpacing.xl,
                    AppSpacing.md,
                  ),
                  child: Text(
                    strings.homeShortcutChooseCycle,
                    style: AppTextStyles.title,
                  ),
                ),
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: false,
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.xl,
                      0,
                      AppSpacing.xl,
                      AppSpacing.xl,
                    ),
                    itemCount: cycles.length,
                    itemBuilder: (BuildContext context, int index) {
                      final ActiveCycleOverview cycle = cycles[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: AppPressable(
                          key: Key('home_cycle_choice_${cycle.cycleId}'),
                          borderRadius: AppRadii.smallBorder,
                          haptics: AppHapticType.tap,
                          onTap: () {
                            Navigator.of(sheetContext).pop();
                            onSelected(cycle.cycleId);
                          },
                          child: AppCard(
                            padding: const EdgeInsets.all(AppSpacing.md),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  cycle.cropName,
                                  style: AppTextStyles.label,
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                Text(
                                  '${cycle.plotName} · ${cycle.farmName}',
                                  style: AppTextStyles.caption.copyWith(
                                    color: context.palette.muted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ShortcutTile extends StatelessWidget {
  const _ShortcutTile({
    required this.icon,
    required this.label,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppPressable(
      borderRadius: AppRadii.cardBorder,
      haptics: AppHapticType.tap,
      onTap: onTap,
      child: RepaintBoundary(
        child: AppCard(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(icon, color: context.palette.primary, size: AppSizes.icon),
              const SizedBox(height: AppSpacing.sm),
              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.caption.copyWith(
                  color: context.palette.ink,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
