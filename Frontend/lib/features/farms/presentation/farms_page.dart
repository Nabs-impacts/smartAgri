import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/i18n/app_localizations.dart';
import '../../../core/i18n/strings_provider.dart';
import '../../../core/network/api_error_messages.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/sync/sync_providers.dart';
import '../../../core/sync/sync_status.dart';
import '../../../design_system/components/app_button.dart';
import '../../../core/haptics/app_haptics.dart';
import '../../../design_system/components/app_card.dart';
import '../../../design_system/components/app_pressable.dart';
import '../../../design_system/components/app_staggered_entrance.dart';
import '../../../design_system/components/app_skeleton.dart';
import '../../../design_system/components/app_error_banner.dart';
import '../../../design_system/components/app_empty_state.dart';
import '../../../design_system/components/app_tab_header.dart';
import '../../../design_system/components/app_text_button.dart';
import '../../../design_system/nav_inset.dart';
import '../../../design_system/tokens.dart';
import '../../../design_system/app_palette.dart';
import '../../catalog/data/catalog_repository.dart';
import '../../catalog/domain/admin_area.dart';
import '../data/farms_providers.dart';
import '../domain/farm.dart';
import 'farm_display.dart';
import '../../../design_system/app_icons.dart';

class FarmsPage extends ConsumerWidget {
  const FarmsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations strings = ref.watch(stringsProvider);
    final AsyncValue<List<Farm>> farms = ref.watch(farmsProvider);
    final ({DateTime? lastSyncAt, SyncStatus status}) sync = ref.watch(
      syncStatusProvider.select(
        (SyncSnapshot value) =>
            (lastSyncAt: value.lastSyncAt, status: value.status),
      ),
    );
    final List<Farm> farmsValue = farms.value ?? const <Farm>[];
    final bool firstSyncLoading =
        farmsValue.isEmpty &&
        sync.lastSyncAt == null &&
        sync.status != SyncStatus.offline;
    final List<AdminArea> areas =
        ref.watch(adminAreasProvider).value ?? <AdminArea>[];

    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await ref.read(syncRunnerProvider)();
          },
          child: CustomScrollView(
            key: const Key('farms_scroll'),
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      AppTabHeader(
                        key: const Key('farms_header'),
                        title: strings.farmsTitle,
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: AppButton(
                          key: const Key('farms_add'),
                          label: strings.farmAdd,
                          icon: const Icon(AppIcons.add),
                          onPressed: () => context.push('/farms/new'),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                    ],
                  ),
                ),
              ),
              if ((farms.isLoading && farms.value == null) || firstSyncLoading)
                SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xl,
                  ),
                  sliver: SliverToBoxAdapter(child: _skeleton(context)),
                )
              else if (farms.hasError && farms.value == null)
                SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xl,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: _error(context, ref, strings, farms.error),
                  ),
                )
              else if (farmsValue.isEmpty)
                SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xl,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: AppCard(
                      child: AppEmptyState.full(
                        illustration: 'assets/illustrations/empty_farm.svg',
                        title: strings.farmsEmpty,
                        titleKey: const Key('farms_empty'),
                      ),
                    ),
                  ),
                )
              else
                ..._farmSlivers(context, strings, farmsValue, areas),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: AppSpacing.xl + appBottomNavInset(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _skeleton(BuildContext context) {
    return const SkeletonList(keyPrefix: 'farms_skeleton');
  }

  List<Widget> _farmSlivers(
    BuildContext context,
    AppLocalizations strings,
    List<Farm> farms,
    List<AdminArea> areas,
  ) {
    final int animated = farms.length > 8 ? 8 : farms.length;
    final int rest = farms.length - animated;
    return <Widget>[
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
        sliver: SliverToBoxAdapter(
          child: AppStaggeredEntrance(
            children: <Widget>[
              for (final Farm farm in farms.take(animated))
                _FarmTile(
                  key: ValueKey<String>('farm_${farm.id}'),
                  farm: farm,
                  region: farmRegionName(farm, areas),
                  onTap: () => context.push('/farms/${farm.id}'),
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
              final Farm farm = farms[animated + index];
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: _FarmTile(
                  key: ValueKey<String>('farm_${farm.id}'),
                  farm: farm,
                  region: farmRegionName(farm, areas),
                  onTap: () => context.push('/farms/${farm.id}'),
                ),
              );
            },
          ),
        ),
    ];
  }

  Widget _error(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations strings,
    Object? error,
  ) {
    final String message = error is ApiException
        ? apiErrorMessage(error, strings)
        : strings.errorGeneric;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        AppErrorBanner(message: message),
        const SizedBox(height: AppSpacing.lg),
        Center(
          child: AppTextButton(
            key: const Key('farms_retry'),
            label: strings.retry,
            onPressed: () => ref.read(farmsProvider.notifier).refresh(),
          ),
        ),
      ],
    );
  }
}

class _FarmTile extends StatelessWidget {
  const _FarmTile({
    required this.farm,
    required this.region,
    required this.onTap,
    super.key,
  });

  final Farm farm;
  final String? region;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AppPressable(
        key: Key('farm_card_${farm.id}'),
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
                  color: context.palette.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  AppIcons.harvest,
                  color: context.palette.primary,
                  size: AppSizes.icon,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(farm.name, style: AppTextStyles.title),
                    if (farm.village != null &&
                        farm.village!.isNotEmpty) ...<Widget>[
                      const SizedBox(height: AppSpacing.xs),
                      Text(farm.village!, style: AppTextStyles.body),
                    ],
                    if (region != null && region!.isNotEmpty) ...<Widget>[
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        region!,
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
