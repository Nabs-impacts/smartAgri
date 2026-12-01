import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/config/app_config.dart';
import 'core/database/database_owner_guard.dart';
import 'core/haptics/app_haptics.dart';
import 'core/i18n/app_localizations.dart';
import 'core/i18n/language_controller.dart';
import 'core/router/app_router.dart';
import 'core/sync/sync_providers.dart';
import 'core/theme/theme_mode_controller.dart';
import 'design_system/components/app_skeleton.dart';
import 'design_system/theme.dart';
import 'features/auth/data/consent_sync_service.dart';

Future<void> main() async {
  AppConfig.validate(isRelease: kReleaseMode, url: AppConfig.apiBaseUrl);
  WidgetsFlutterBinding.ensureInitialized();
  final Future<void> frenchDates = initializeDateFormatting('fr');
  final Future<void> englishDates = initializeDateFormatting('en');
  final Future<SharedPreferences> preferencesFuture =
      SharedPreferences.getInstance();
  await Future.wait<void>(<Future<void>>[frenchDates, englishDates]);
  final SharedPreferences preferences = await preferencesFuture;
  if (preferences.getString(LanguageController.storageKey) == null &&
      WidgetsBinding.instance.platformDispatcher.locale.languageCode == 'en') {
    await preferences.setString(LanguageController.storageKey, 'en');
  }
  runApp(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
      child: const GonataApp(),
    ),
  );
}

class GonataApp extends ConsumerWidget {
  const GonataApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _DeferredStartup(
      child: MaterialApp.router(
        onGenerateTitle: (BuildContext context) =>
            AppLocalizations.of(context).appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ref.watch(themeModeControllerProvider),
        builder: (BuildContext context, Widget? child) {
          final bool isDark = Theme.of(context).brightness == Brightness.dark;
          return AnnotatedRegion<SystemUiOverlayStyle>(
            value: isDark
                ? AppTheme.darkOverlayStyle
                : AppTheme.lightOverlayStyle,
            child: AppSkeletonScope(child: child ?? const SizedBox.shrink()),
          );
        },
        locale: Locale(ref.watch(languageControllerProvider).apiCode),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        routerConfig: ref.watch(routerProvider),
      ),
    );
  }
}

class _DeferredStartup extends ConsumerStatefulWidget {
  const _DeferredStartup({required this.child});

  final Widget child;

  @override
  ConsumerState<_DeferredStartup> createState() => _DeferredStartupState();
}

class _DeferredStartupState extends ConsumerState<_DeferredStartup> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((Duration _) {
      if (!mounted) {
        return;
      }
      ref.read(consentSyncStartupProvider);
      ref.read(databaseOwnerGuardProvider);
      ref.read(syncSchedulerProvider);
      ref.read(hapticsControllerProvider);
    });
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
