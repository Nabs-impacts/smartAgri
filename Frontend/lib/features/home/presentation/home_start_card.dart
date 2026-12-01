import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/i18n/app_localizations.dart';
import '../../../core/i18n/strings_provider.dart';
import '../../../design_system/components/app_button.dart';
import '../../../design_system/components/app_card.dart';
import '../../../design_system/tokens.dart';

class HomeStartCard extends ConsumerWidget {
  const HomeStartCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations strings = ref.watch(stringsProvider);
    return AppCard(
      key: const Key('home_welcome'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(strings.homeStartTitle, style: AppTextStyles.title),
          const SizedBox(height: AppSpacing.sm),
          Text(strings.homeStartBody, style: AppTextStyles.body),
          const SizedBox(height: AppSpacing.lg),
          SizedBox(
            width: double.infinity,
            child: AppButton(
              key: const Key('home_start_farm'),
              label: strings.homeStartAction,
              onPressed: () => context.push('/farms/new'),
            ),
          ),
        ],
      ),
    );
  }
}
