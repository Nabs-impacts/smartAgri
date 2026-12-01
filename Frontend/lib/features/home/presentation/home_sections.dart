import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/i18n/app_localizations.dart';
import '../../../core/i18n/strings_provider.dart';
import '../../../design_system/components/app_skeleton.dart';
import '../../../design_system/tokens.dart';
import '../data/home_providers.dart';
import 'home_active_cycles_section.dart';
import 'home_recent_activities_section.dart';
import 'home_shortcuts.dart';
import 'home_start_card.dart';

class HomeSections extends ConsumerWidget {
  const HomeSections({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ({bool loading, bool? hasFarms}) state = ref.watch(
      hasFarmsProvider.select(
        (AsyncValue<bool> value) => (
          loading: value.isLoading && !value.hasValue,
          hasFarms: value.value,
        ),
      ),
    );
    if (state.loading) {
      return const HomeSectionsSkeleton();
    }
    if (state.hasFarms == false) {
      return const HomeStartCard();
    }
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        HomeActiveCyclesSection(),
        SizedBox(height: AppSpacing.xl),
        HomeRecentActivitiesSection(),
        SizedBox(height: AppSpacing.xl),
        HomeShortcuts(),
      ],
    );
  }
}

class HomeSectionsSkeleton extends ConsumerWidget {
  const HomeSectionsSkeleton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations strings = ref.watch(stringsProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(strings.homeActiveCyclesTitle, style: AppTextStyles.title),
        const SizedBox(height: AppSpacing.md),
        const HomeCyclesSkeleton(),
        const SizedBox(height: AppSpacing.xl),
        const SkeletonList(count: 2, keyPrefix: 'home_sections_skeleton'),
      ],
    );
  }
}
