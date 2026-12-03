import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/sync/sync_providers.dart';
import '../../design_system/app_palette.dart';
import '../../design_system/nav_inset.dart';
import '../../design_system/tokens.dart';
import '../diagnostics/data/diagnostics_history_provider.dart';
import '../profile/data/me_repository.dart';
import '../weather/data/weather_repository.dart';
import 'presentation/home_diagnostic_card.dart';
import 'presentation/home_greeting.dart';
import 'presentation/home_header.dart';
import 'presentation/home_latest_diagnostics_section.dart';
import 'presentation/home_sections.dart';
import 'presentation/home_sync_pill.dart';
import 'presentation/home_weather_card.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: RefreshIndicator(
          key: const Key('home_refresh'),
          onRefresh: () => _refresh(ref),
          child: ListView(
            key: const Key('home_scroll'),
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              AppSpacing.xl,
              AppSpacing.lg,
              AppSpacing.xl,
              AppSpacing.xl + appBottomNavInset(context),
            ),
            children: const <Widget>[
              HomeHeader(),
              SizedBox(height: AppSpacing.xl),
              HomeGreeting(),
              SizedBox(height: AppSpacing.md),
              HomeSyncPill(),
              SizedBox(height: AppSpacing.lg),
              HomeWeatherCard(),
              SizedBox(height: AppSpacing.xl),
              HomeDiagnosticCard(),
              SizedBox(height: AppSpacing.xl),
              HomeSections(),
              SizedBox(height: AppSpacing.xl),
              HomeLatestDiagnosticsSection(),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _refresh(WidgetRef ref) async {
    try {
      await ref.read(syncRunnerProvider)();
    } catch (_) {}
    ref.invalidate(weatherProvider);
    await Future.wait(<Future<void>>[
      ref.read(meProvider.notifier).refresh(),
      ref.read(diagnosticsHistoryProvider.notifier).refresh(),
    ]);
  }
}
