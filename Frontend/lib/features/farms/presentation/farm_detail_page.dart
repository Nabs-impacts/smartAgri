import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/i18n/app_localizations.dart';
import '../../../core/i18n/strings_provider.dart';
import '../../../core/network/error_messages.dart';
import '../../../core/haptics/app_haptics.dart';
import '../../../design_system/components/app_card.dart';
import '../../../design_system/components/app_skeleton.dart';
import '../../../design_system/components/app_staggered_entrance.dart';
import '../../../design_system/components/app_pressable.dart';
import '../../../design_system/components/app_error_banner.dart';
import '../../../design_system/components/app_screen_bar.dart';
import '../../../design_system/components/app_text_button.dart';
import '../../../design_system/tokens.dart';
import '../../../design_system/app_palette.dart';
import '../../catalog/data/catalog_repository.dart';
import '../../catalog/domain/admin_area.dart';
import '../data/farms_providers.dart';
import '../domain/farm.dart';
import '../domain/farms_exception.dart';
import '../domain/plot.dart';
import 'farm_display.dart';
import '../../../design_system/app_icons.dart';

class FarmDetailPage extends ConsumerStatefulWidget {
  const FarmDetailPage({required this.farmId, super.key});

  final String farmId;

  @override
  ConsumerState<FarmDetailPage> createState() => _FarmDetailPageState();
}

class _FarmDetailPageState extends ConsumerState<FarmDetailPage> {
  bool _deleting = false;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations strings = ref.watch(stringsProvider);
    final AsyncValue<List<Farm>> farms = ref.watch(farmsProvider);
    Farm? farm;
    for (final Farm item in farms.value ?? <Farm>[]) {
      if (item.id == widget.farmId) {
        farm = item;
        break;
      }
    }
    if (farm == null) {
      return Scaffold(
        backgroundColor: context.palette.background,
        appBar: AppScreenBar(title: strings.farmDetailsTitle),
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: farms.isLoading
                  ? const SkeletonList(
                      count: 3,
                      keyPrefix: 'farm_detail_skeleton',
                    )
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Text(
                          farms.hasError
                              ? localizedErrorMessage(farms.error!, strings)
                              : strings.farmNotFound,
                          style: AppTextStyles.body,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        AppTextButton(
                          key: const Key('farm_detail_retry'),
                          label: strings.retry,
                          onPressed: () =>
                              ref.read(farmsProvider.notifier).refresh(),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      );
    }
    final Farm currentFarm = farm;
    final List<AdminArea> areas =
        ref.watch(adminAreasProvider).value ?? <AdminArea>[];
    final AsyncValue<List<Plot>> plots = ref.watch(
      farmPlotsProvider(currentFarm.id),
    );
    return Scaffold(
      backgroundColor: context.palette.background,
      appBar: AppScreenBar(
        title: currentFarm.name,
        showHome: true,
        actions: <Widget>[
          PopupMenuButton<String>(
            key: const Key('farm_actions'),
            enabled: !_deleting,
            icon: const Icon(AppIcons.more),
            onSelected: (String value) {
              if (_deleting) {
                return;
              }
              if (value == 'edit') {
                context.push('/farms/${currentFarm.id}/edit');
              } else {
                _confirmDelete(strings, currentFarm);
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
        child: RefreshIndicator(
          onRefresh: () async {
            try {
              await Future.wait(<Future<void>>[
                ref.read(farmsProvider.notifier).refresh(),
                ref.read(farmPlotsProvider(currentFarm.id).notifier).refresh(),
              ]).timeout(refreshGestureTimeout);
            } catch (_) {}
          },
          child: CustomScrollView(
            key: const Key('farm_detail_scroll'),
            physics: const AlwaysScrollableScrollPhysics(),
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
                        Text(currentFarm.name, style: AppTextStyles.title),
                        if (currentFarm.village != null &&
                            currentFarm.village!.isNotEmpty) ...<Widget>[
                          const SizedBox(height: AppSpacing.sm),
                          Text(currentFarm.village!, style: AppTextStyles.body),
                        ],
                        if (farmRegionName(currentFarm, areas) !=
                            null) ...<Widget>[
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            farmRegionName(currentFarm, areas)!,
                            style: AppTextStyles.caption.copyWith(
                              color: context.palette.muted,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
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
                          strings.plotsTitle,
                          style: AppTextStyles.title,
                        ),
                      ),
                      AppTextButton(
                        key: const Key('farm_add_plot'),
                        label: strings.plotAdd,
                        onPressed: _deleting
                            ? null
                            : () => context.push(
                                '/farms/${currentFarm.id}/plots/new',
                              ),
                      ),
                    ],
                  ),
                ),
              ),
              ..._plotsSlivers(context, strings, currentFarm, plots),
              const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xl)),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _plotsSlivers(
    BuildContext context,
    AppLocalizations strings,
    Farm currentFarm,
    AsyncValue<List<Plot>> plots,
  ) {
    if (plots.isLoading && plots.value == null) {
      return <Widget>[
        const SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.xl),
          sliver: SliverToBoxAdapter(
            child: SkeletonList(count: 2, keyPrefix: 'farm_plots_skeleton'),
          ),
        ),
      ];
    }
    if (plots.hasError && plots.value == null) {
      return <Widget>[
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                AppErrorBanner(
                  message: localizedErrorMessage(plots.error!, strings),
                ),
                const SizedBox(height: AppSpacing.lg),
                Center(
                  child: AppTextButton(
                    key: const Key('farm_plots_retry'),
                    label: strings.retry,
                    onPressed: () => ref
                        .read(farmPlotsProvider(currentFarm.id).notifier)
                        .refresh(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ];
    }
    final List<Plot> items = plots.value ?? const <Plot>[];
    if (items.isEmpty) {
      return <Widget>[
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
          sliver: SliverToBoxAdapter(
            child: AppCard(
              child: Text(
                strings.plotsEmpty,
                key: const Key('farm_plots_empty'),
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
              for (final Plot plot in items.take(animated))
                _PlotTile(
                  key: ValueKey<String>('plot_${plot.id}'),
                  strings: strings,
                  plot: plot,
                  onTap: () => context.push('/plots/${plot.id}'),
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
              final Plot plot = items[animated + index];
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: _PlotTile(
                  key: ValueKey<String>('plot_${plot.id}'),
                  strings: strings,
                  plot: plot,
                  onTap: () => context.push('/plots/${plot.id}'),
                ),
              );
            },
          ),
        ),
    ];
  }

  Future<void> _confirmDelete(AppLocalizations strings, Farm farm) async {
    if (_deleting) {
      return;
    }
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(strings.farmDeleteTitle),
          content: Text(strings.farmDeleteMessage),
          actions: <Widget>[
            AppTextButton(
              key: const Key('farm_delete_cancel'),
              label: strings.cancel,
              variant: AppTextButtonVariant.muted,
              onPressed: () => Navigator.of(dialogContext).pop(false),
            ),
            AppTextButton(
              key: const Key('farm_delete_confirm'),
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
          .read(farmsProvider.notifier)
          .deleteFarm(farm.id)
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

class _PlotTile extends StatelessWidget {
  const _PlotTile({
    required this.strings,
    required this.plot,
    required this.onTap,
    super.key,
  });

  final AppLocalizations strings;
  final Plot plot;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final List<String> details = <String>[
      if (plot.areaHa != null) formatAreaHa(plot.areaHa!),
      if (plot.soilType != null) soilTypeLabel(strings, plot.soilType!),
      if (plot.irrigation != null)
        irrigationTypeLabel(strings, plot.irrigation!),
    ];
    return RepaintBoundary(
      child: AppPressable(
        key: Key('plot_card_${plot.id}'),
        borderRadius: AppRadii.cardBorder,
        haptics: AppHapticType.tap,
        onTap: onTap,
        child: AppCard(
          child: Row(
            children: <Widget>[
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: context.palette.surface,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  AppIcons.location,
                  color: context.palette.tertiary,
                  size: AppSizes.icon,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(plot.name, style: AppTextStyles.title),
                    if (details.isNotEmpty) ...<Widget>[
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        details.join(' · '),
                        style: AppTextStyles.caption.copyWith(
                          color: context.palette.muted,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Icon(
                AppIcons.chevronRight,
                color: context.palette.muted,
                size: AppSizes.icon,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
