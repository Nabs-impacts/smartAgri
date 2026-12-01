import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/i18n/app_localizations.dart';
import '../../../core/i18n/strings_provider.dart';
import '../../../core/haptics/app_haptics.dart';
import '../../../core/network/error_messages.dart';
import '../../../design_system/components/app_async_view.dart';
import '../../../design_system/components/app_card.dart';
import '../../../design_system/components/app_skeleton.dart';
import '../../../design_system/components/app_staggered_entrance.dart';
import '../../../design_system/components/app_pressable.dart';
import '../../../design_system/components/app_error_banner.dart';
import '../../../design_system/components/app_screen_bar.dart';
import '../../../design_system/components/app_status_chip.dart';
import '../../../design_system/components/app_text_button.dart';
import '../../../design_system/tokens.dart';
import '../../../design_system/app_palette.dart';
import '../../catalog/data/catalog_repository.dart';
import '../../cycles/data/cycles_providers.dart';
import '../../cycles/domain/cycle.dart';
import '../../cycles/presentation/cycle_display.dart';
import '../../cycles/presentation/cycle_format.dart';
import '../data/farms_providers.dart';
import '../domain/farms_exception.dart';
import '../domain/plot.dart';
import 'farm_display.dart';
import 'plot_map.dart';
import '../../../design_system/app_icons.dart';

class PlotDetailPage extends ConsumerStatefulWidget {
  const PlotDetailPage({required this.plotId, super.key});

  final String plotId;

  @override
  ConsumerState<PlotDetailPage> createState() => _PlotDetailPageState();
}

class _PlotDetailPageState extends ConsumerState<PlotDetailPage> {
  bool _deleting = false;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations strings = ref.watch(stringsProvider);
    final AsyncValue<Plot> plot = ref.watch(plotProvider(widget.plotId));
    return Scaffold(
      backgroundColor: context.palette.background,
      appBar: AppScreenBar(
        title: strings.plotDetailsTitle,
        showHome: true,
        actions: <Widget>[
          if (plot.value != null)
            PopupMenuButton<String>(
              key: const Key('plot_actions'),
              enabled: !_deleting,
              icon: const Icon(AppIcons.more),
              onSelected: (String value) {
                if (_deleting) {
                  return;
                }
                if (value == 'edit') {
                  context.push('/plots/${widget.plotId}/edit');
                } else {
                  _confirmDelete(strings, plot.value!);
                }
              },
              itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                PopupMenuItem<String>(
                  value: 'edit',
                  child: Text(strings.farmEdit),
                ),
                PopupMenuItem<String>(
                  value: 'delete',
                  enabled: !_deleting,
                  child: Text(strings.farmDelete),
                ),
              ],
            ),
        ],
      ),
      body: SafeArea(
        child: AppAsyncView<Plot>(
          value: plot,
          onRetry: () => ref.invalidate(plotProvider(widget.plotId)),
          loadingBuilder: (BuildContext context) => const Padding(
            padding: EdgeInsets.all(AppSpacing.xl),
            child: SkeletonList(keyPrefix: 'plot_detail_skeleton'),
          ),
          errorBuilder:
              (BuildContext context, Object error, StackTrace? stackTrace) =>
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.xl),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Text(
                            strings.plotNotFound,
                            style: AppTextStyles.body,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          AppTextButton(
                            key: const Key('plot_detail_retry'),
                            label: strings.retry,
                            onPressed: () =>
                                ref.invalidate(plotProvider(widget.plotId)),
                          ),
                        ],
                      ),
                    ),
                  ),
          builder: (BuildContext context, Plot data) => CustomScrollView(
            key: const Key('plot_detail_scroll'),
            slivers: <Widget>[
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.xl,
                  AppSpacing.lg,
                  AppSpacing.xl,
                  0,
                ),
                sliver: SliverToBoxAdapter(
                  child: AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(data.name, style: AppTextStyles.title),
                        if (data.areaHa != null) ...<Widget>[
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            formatAreaHa(data.areaHa!),
                            key: const Key('plot_detail_area'),
                            style: AppTextStyles.body,
                          ),
                        ],
                        if (data.soilType != null) ...<Widget>[
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            '${strings.plotSoilLabel} : ${soilTypeLabel(strings, data.soilType!)}',
                            style: AppTextStyles.body,
                          ),
                        ],
                        if (data.irrigation != null) ...<Widget>[
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            '${strings.plotIrrigationLabel} : ${irrigationTypeLabel(strings, data.irrigation!)}',
                            style: AppTextStyles.body,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              if (data.geometry != null)
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.xl,
                    AppSpacing.lg,
                    AppSpacing.xl,
                    0,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: PlotMap(
                      key: const Key('plot_detail_map'),
                      points: data.geometry!.ring,
                      height: 220,
                    ),
                  ),
                ),
              _CyclesSection(plotId: widget.plotId, strings: strings),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.xl,
                  AppSpacing.xl,
                  AppSpacing.xl,
                  AppSpacing.xl,
                ),
                sliver: SliverToBoxAdapter(
                  child: _ComingSoonSection(
                    title: strings.plotDiagnosticsTitle,
                    message: strings.comingSoon,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _confirmDelete(AppLocalizations strings, Plot plot) async {
    if (_deleting) {
      return;
    }
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(strings.plotDeleteTitle),
          content: Text(strings.plotDeleteMessage),
          actions: <Widget>[
            AppTextButton(
              key: const Key('plot_delete_cancel'),
              label: strings.cancel,
              variant: AppTextButtonVariant.muted,
              onPressed: () => Navigator.of(dialogContext).pop(false),
            ),
            AppTextButton(
              key: const Key('plot_delete_confirm'),
              label: strings.farmDelete,
              onPressed: () => Navigator.of(dialogContext).pop(true),
            ),
          ],
        );
      },
    );
    if (confirmed != true || !mounted || _deleting) {
      return;
    }
    setState(() => _deleting = true);
    try {
      await ref
          .read(farmPlotsProvider(plot.farmId).notifier)
          .deletePlot(plot.id)
          .timeout(localWriteTimeout);
      if (mounted) {
        context.pop();
      }
    } catch (error) {
      if (mounted) {
        final String message = localizedErrorMessage(
          error,
          strings,
          domainMessage: (Object err) => err is FarmsDomainException
              ? farmsDomainErrorMessage(strings, err)
              : null,
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(message)));
      }
    } finally {
      if (mounted) {
        setState(() => _deleting = false);
      }
    }
  }
}

class _CyclesSection extends ConsumerWidget {
  const _CyclesSection({required this.plotId, required this.strings});

  final String plotId;
  final AppLocalizations strings;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<List<Cycle>> cycles = ref.watch(cyclesProvider(plotId));
    return SliverMainAxisGroup(
      slivers: <Widget>[
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.xl,
            AppSpacing.xl,
            AppSpacing.md,
          ),
          sliver: SliverToBoxAdapter(
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    strings.plotCyclesTitle,
                    style: AppTextStyles.title,
                  ),
                ),
                AppTextButton(
                  key: const Key('plot_add_cycle'),
                  label: strings.cycleAdd,
                  onPressed: () => context.push('/plots/$plotId/cycles/new'),
                ),
              ],
            ),
          ),
        ),
        ..._cycleSlivers(context, ref, cycles),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.xs,
            AppSpacing.xl,
            0,
          ),
          sliver: SliverToBoxAdapter(
            child: Align(
              alignment: Alignment.centerLeft,
              child: AppTextButton(
                key: const Key('plot_timeline_link'),
                label: strings.plotTimelineLink,
                onPressed: () => context.push('/plots/$plotId/timeline'),
              ),
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _cycleSlivers(
    BuildContext context,
    WidgetRef ref,
    AsyncValue<List<Cycle>> cycles,
  ) {
    if (cycles.isLoading && cycles.value == null) {
      return <Widget>[
        const SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.xl),
          sliver: SliverToBoxAdapter(
            child: SkeletonList(count: 2, keyPrefix: 'plot_cycles_skeleton'),
          ),
        ),
      ];
    }
    if (cycles.hasError && cycles.value == null) {
      return <Widget>[
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                AppErrorBanner(
                  message: localizedErrorMessage(cycles.error!, strings),
                ),
                const SizedBox(height: AppSpacing.md),
                Center(
                  child: AppTextButton(
                    key: const Key('plot_cycles_retry'),
                    label: strings.retry,
                    onPressed: () => ref.invalidate(cyclesProvider(plotId)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ];
    }
    final List<Cycle> items = cycles.value ?? const <Cycle>[];
    if (items.isEmpty) {
      return <Widget>[
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
          sliver: SliverToBoxAdapter(
            child: AppCard(
              child: Text(
                strings.plotCyclesEmpty,
                key: const Key('plot_cycles_empty'),
                style: AppTextStyles.body.copyWith(
                  color: context.palette.muted,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ];
    }
    final int animated = items.length > 8 ? 8 : items.length;
    final int rest = items.length - animated;
    return <Widget>[
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
        sliver: SliverToBoxAdapter(
          child: AppStaggeredEntrance(
            children: <Widget>[
              for (final Cycle cycle in items.take(animated))
                _CycleTile(
                  key: ValueKey<String>('cycle_${cycle.id}'),
                  strings: strings,
                  cycle: cycle,
                ),
            ],
          ),
        ),
      ),
      if (rest > 0)
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
          sliver: SliverList.builder(
            itemCount: rest,
            itemBuilder: (BuildContext context, int index) {
              final Cycle cycle = items[animated + index];
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: _CycleTile(
                  key: ValueKey<String>('cycle_${cycle.id}'),
                  strings: strings,
                  cycle: cycle,
                ),
              );
            },
          ),
        ),
    ];
  }
}

class _CycleTile extends ConsumerWidget {
  const _CycleTile({required this.strings, required this.cycle, super.key});

  final AppLocalizations strings;
  final Cycle cycle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String? cropName = ref.watch(cultureNameProvider(cycle.cropId)).value;
    return RepaintBoundary(
      child: AppPressable(
        key: Key('cycle_card_${cycle.id}'),
        borderRadius: AppRadii.cardBorder,
        haptics: AppHapticType.tap,
        onTap: () => context.push('/cycles/${cycle.id}'),
        child: AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: Text(
                      cropName ?? cycle.cropId.toString(),
                      style: AppTextStyles.title,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  AppStatusChip(
                    label: cycleStatusLabel(strings, cycle.status),
                    variant: cycleStatusVariant(cycle.status),
                  ),
                ],
              ),
              if (cycle.variety != null &&
                  cycle.variety!.isNotEmpty) ...<Widget>[
                const SizedBox(height: AppSpacing.xs),
                Text(cycle.variety!, style: AppTextStyles.body),
              ],
              if (cycle.sowingDate != null) ...<Widget>[
                const SizedBox(height: AppSpacing.xs),
                Text(
                  '${strings.cycleSowingDate} : '
                  '${formatLongDate(strings, cycle.sowingDate!)}',
                  style: AppTextStyles.caption.copyWith(
                    color: context.palette.muted,
                  ),
                ),
              ],
              if (cycle.expectedHarvestDate != null) ...<Widget>[
                const SizedBox(height: AppSpacing.xs),
                Text(
                  '${strings.cycleExpectedHarvestDate} : '
                  '${formatLongDate(strings, cycle.expectedHarvestDate!)}',
                  style: AppTextStyles.caption.copyWith(
                    color: context.palette.muted,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ComingSoonSection extends StatelessWidget {
  const _ComingSoonSection({required this.title, required this.message});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(title, style: AppTextStyles.title),
          const SizedBox(height: AppSpacing.sm),
          Text(
            message,
            style: AppTextStyles.body.copyWith(color: context.palette.muted),
          ),
        ],
      ),
    );
  }
}
