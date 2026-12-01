import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/i18n/app_localizations.dart';
import '../../../core/i18n/strings_provider.dart';
import '../../../design_system/app_icons.dart';
import '../../../design_system/app_palette.dart';
import '../../../design_system/components/app_card.dart';
import '../../../design_system/components/app_status_chip.dart';
import '../../../design_system/tokens.dart';
import '../../weather/data/weather_repository.dart';
import '../../weather/domain/weather.dart';

class HomeWeatherCard extends ConsumerWidget {
  const HomeWeatherCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations strings = ref.watch(stringsProvider);
    final Weather weather = ref.watch(weatherProvider);
    final String temperature = formatWeatherNumber(weather.temperatureC);
    return AppCard(
      key: const Key('home_weather_card'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: context.palette.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  AppIcons.sun,
                  color: context.palette.secondary,
                  size: 28,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '$temperature°',
                      key: const Key('home_temperature'),
                      maxLines: 1,
                      style: AppTextStyles.displayAccent.copyWith(
                        color: context.palette.secondaryText,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      strings.homeWeatherCondition(
                        formatWeatherNumber(weather.rainRiskPercent),
                      ),
                      style: AppTextStyles.body,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: <Widget>[
              _WeatherPill(
                icon: AppIcons.wind,
                label: strings.homeWeatherWind(
                  formatWeatherNumber(weather.windKmh),
                ),
                background: context.palette.primaryContainer,
                foreground: context.palette.onPrimaryContainer,
              ),
              _WeatherPill(
                icon: weather.soilStatus == SoilStatus.dry
                    ? AppIcons.sun
                    : AppIcons.leaf,
                label: soilStatusLabel(strings, weather.soilStatus),
                background: context.palette.secondaryContainer,
                foreground: context.palette.onSecondaryContainer,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Align(
            alignment: Alignment.centerRight,
            child: AppStatusChip(
              label: strings.homeDemoData,
              variant: AppStatusChipVariant.warning,
            ),
          ),
        ],
      ),
    );
  }
}

String formatWeatherNumber(num value) {
  if (value is int || value == value.roundToDouble()) {
    return value.toInt().toString();
  }
  return value.toString();
}

String soilStatusLabel(AppLocalizations strings, SoilStatus status) {
  switch (status) {
    case SoilStatus.good:
      return strings.homeWeatherSoilGood;
    case SoilStatus.dry:
      return strings.homeWeatherSoilDry;
    case SoilStatus.wet:
      return strings.homeWeatherSoilWet;
  }
}

class _WeatherPill extends StatelessWidget {
  const _WeatherPill({
    required this.icon,
    required this.label,
    required this.background,
    required this.foreground,
  });

  final IconData icon;
  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: AppRadii.pillBorder,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, size: AppSizes.smallIcon, color: foreground),
          const SizedBox(width: AppSpacing.xs),
          Text(
            label,
            style: AppTextStyles.caption.copyWith(
              color: foreground,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
