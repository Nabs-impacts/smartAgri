import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/i18n/app_localizations.dart';
import '../../../core/i18n/strings_provider.dart';
import '../../../core/haptics/app_haptics.dart';
import '../../../design_system/components/app_card.dart';
import '../../../design_system/components/app_skeleton.dart';
import '../../../design_system/components/app_pressable.dart';
import '../../../design_system/components/app_error_banner.dart';
import '../../../design_system/components/app_screen_bar.dart';
import '../../../design_system/components/app_text_button.dart';
import '../../../design_system/tokens.dart';
import '../../../design_system/app_palette.dart';
import '../../catalog/data/catalog_repository.dart';
import '../data/cycles_providers.dart';
import '../domain/cycle.dart';
import '../domain/timeline_entry.dart';
import 'cycle_display.dart';
import 'cycle_format.dart';
import '../../../design_system/app_icons.dart';

class PlotTimelinePage extends ConsumerWidget {
  const PlotTimelinePage({required this.plotId, super.key});

  final String plotId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations strings = ref.watch(stringsProvider);
    final AsyncValue<List<TimelineEntry>> timeline = ref.watch(
      plotTimelineProvider(plotId),
    );
    return Scaffold(
      backgroundColor: context.palette.background,
      appBar: AppScreenBar(title: strings.plotTimelineTitle),
      body: SafeArea(
        child: timeline.when(
          loading: () => const Padding(
            padding: EdgeInsets.all(AppSpacing.xl),
            child: SkeletonList(keyPrefix: 'plot_timeline_skeleton'),
          ),
          error: (Object error, StackTrace stackTrace) => Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  AppErrorBanner(message: strings.errorGeneric),
                  const SizedBox(height: AppSpacing.lg),
                  AppTextButton(
                    key: const Key('timeline_retry'),
                    label: strings.retry,
                    onPressed: () =>
                        ref.invalidate(plotTimelineProvider(plotId)),
                  ),
                ],
              ),
            ),
          ),
          data: (List<TimelineEntry> entries) =>
              _TimelineList(strings: strings, plotId: plotId, entries: entries),
        ),
      ),
    );
  }
}

class _TimelineList extends StatelessWidget {
  const _TimelineList({
    required this.strings,
    required this.plotId,
    required this.entries,
  });

  final AppLocalizations strings;
  final String plotId;
  final List<TimelineEntry> entries;

  @override
  Widget build(BuildContext context) {
    final List<_TimelineItem> items = <_TimelineItem>[];
    int? currentYear;
    int? currentMonth;
    for (final TimelineEntry entry in entries) {
      if (entry.date.year != currentYear || entry.date.month != currentMonth) {
        currentYear = entry.date.year;
        currentMonth = entry.date.month;
        items.add(
          _TimelineItem.month(
            date: entry.date,
            topSpacing: items.isEmpty ? 0 : AppSpacing.lg,
          ),
        );
      }
      items.add(_TimelineItem.entry(entry));
    }
    return CustomScrollView(
      key: const Key('timeline_scroll'),
      slivers: <Widget>[
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.lg,
            AppSpacing.xl,
            0,
          ),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(
                  strings.plotTimelineDiagnosticsHint,
                  key: const Key('timeline_diagnostics_hint'),
                  style: AppTextStyles.caption.copyWith(
                    color: context.palette.muted,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
              ],
            ),
          ),
        ),
        if (entries.isEmpty)
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
            sliver: SliverToBoxAdapter(
              child: AppCard(
                child: Text(
                  strings.plotTimelineEmpty,
                  key: const Key('timeline_empty'),
                  style: AppTextStyles.body.copyWith(
                    color: context.palette.muted,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
            sliver: SliverList.builder(
              itemCount: items.length,
              itemBuilder: (BuildContext context, int index) {
                final _TimelineItem item = items[index];
                if (item.date != null) {
                  return Padding(
                    padding: EdgeInsets.only(
                      top: item.topSpacing,
                      bottom: AppSpacing.sm,
                    ),
                    child: Text(
                      formatMonthYear(strings, item.date!),
                      key: Key(
                        'timeline_month_${item.date!.year}_${item.date!.month}',
                      ),
                      style: AppTextStyles.title,
                    ),
                  );
                }
                return Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: _TimelineRow(
                    key: ValueKey<String>('timeline_${item.entry!.id}'),
                    strings: strings,
                    plotId: plotId,
                    entry: item.entry!,
                  ),
                );
              },
            ),
          ),
        const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xl)),
      ],
    );
  }
}

class _TimelineItem {
  const _TimelineItem.month({
    required DateTime this.date,
    required this.topSpacing,
  }) : entry = null;

  const _TimelineItem.entry(TimelineEntry this.entry)
    : date = null,
      topSpacing = 0;

  final DateTime? date;
  final TimelineEntry? entry;
  final double topSpacing;
}

class _TimelineRow extends ConsumerWidget {
  const _TimelineRow({
    required this.strings,
    required this.plotId,
    required this.entry,
    super.key,
  });

  final AppLocalizations strings;
  final String plotId;
  final TimelineEntry entry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<Cycle> cycles =
        ref.watch(cyclesProvider(plotId)).value ?? <Cycle>[];
    Cycle? cycle;
    for (final Cycle item in cycles) {
      if (item.id == timelineEntryCycleId(entry)) {
        cycle = item;
        break;
      }
    }
    final String? cropName = cycle == null
        ? null
        : ref.watch(cultureNameProvider(cycle.cropId)).value;
    final List<String> details = timelineEntryDetails(strings, entry);
    return RepaintBoundary(
      child: AppPressable(
        key: Key('timeline_entry_${entry.id}'),
        borderRadius: AppRadii.cardBorder,
        haptics: AppHapticType.tap,
        onTap: () => context.push('/cycles/${timelineEntryCycleId(entry)}'),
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
                  timelineEntryIcon(entry),
                  color: context.palette.tertiary,
                  size: AppSizes.icon,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      <String>[
                        if (cropName != null && cropName.isNotEmpty) cropName,
                        timelineEntryTypeLabel(strings, entry),
                      ].join(' · '),
                      style: AppTextStyles.label,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      formatLongDate(strings, entry.date),
                      style: AppTextStyles.caption.copyWith(
                        color: context.palette.muted,
                      ),
                    ),
                    if (details.isNotEmpty) ...<Widget>[
                      const SizedBox(height: AppSpacing.xs),
                      Text(details.join(' · '), style: AppTextStyles.body),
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
