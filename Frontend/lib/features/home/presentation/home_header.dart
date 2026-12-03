import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/haptics/app_haptics.dart';
import '../../../core/i18n/app_language.dart';
import '../../../core/i18n/app_localizations.dart';
import '../../../core/i18n/language_controller.dart';
import '../../../core/i18n/strings_provider.dart';
import '../../../design_system/app_icons.dart';
import '../../../design_system/app_palette.dart';
import '../../../design_system/components/app_pressable.dart';
import '../../../design_system/components/gonata_logo.dart';
import '../../../design_system/components/language_switcher.dart';
import '../../../design_system/tokens.dart';
import '../../auth/domain/user_profile.dart';
import '../../profile/data/me_repository.dart';

class HomeHeader extends ConsumerWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations strings = ref.watch(stringsProvider);
    final AppLanguage language = ref.watch(languageControllerProvider);
    final String? fullName = ref.watch(
      currentUserProvider.select((UserProfile? user) => user?.fullName),
    );
    final Widget switcher = LanguageSwitcher(
      value: language,
      onChanged: (AppLanguage value) =>
          ref.read(languageControllerProvider.notifier).set(value),
    );
    final Widget profile = _ProfileButton(
      initials: initialsFromFullName(fullName),
      semanticLabel: strings.homeProfileSemantic,
      onTap: () => context.push('/profile'),
    );
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final Widget logo = const GonataLogo.full(
          key: Key('home_logo'),
          width: 120,
        );
        final double textScale = MediaQuery.textScalerOf(context).scale(1);
        final bool twoRows =
            constraints.maxWidth < 340 ||
            (textScale >= 1.3 && constraints.maxWidth < 360);
        if (twoRows) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Row(children: <Widget>[logo, const Spacer(), profile]),
              const SizedBox(height: AppSpacing.sm),
              Align(alignment: Alignment.centerRight, child: switcher),
            ],
          );
        }
        return Row(
          children: <Widget>[
            Flexible(child: logo),
            const SizedBox(width: AppSpacing.sm),
            switcher,
            const SizedBox(width: AppSpacing.sm),
            profile,
          ],
        );
      },
    );
  }
}

String initialsFromFullName(String? fullName) {
  if (fullName == null) {
    return '';
  }
  final List<String> parts = fullName
      .trim()
      .split(RegExp(r'\s+'))
      .where((String part) => part.isNotEmpty)
      .toList();
  if (parts.isEmpty) {
    return '';
  }
  if (parts.length == 1) {
    return parts.first.substring(0, 1).toUpperCase();
  }
  return '${parts.first.substring(0, 1)}${parts.last.substring(0, 1)}'
      .toUpperCase();
}

class _ProfileButton extends StatelessWidget {
  const _ProfileButton({
    required this.initials,
    required this.semanticLabel,
    required this.onTap,
  });

  final String initials;
  final String semanticLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppPressable(
      key: const Key('home_profile'),
      borderRadius: AppRadii.pillBorder,
      haptics: AppHapticType.tap,
      semanticLabel: semanticLabel,
      onTap: onTap,
      child: Container(
        width: AppSizes.touchTarget,
        height: AppSizes.touchTarget,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: context.palette.primaryContainer,
          shape: BoxShape.circle,
        ),
        child: initials.isEmpty
            ? Icon(
                AppIcons.profile,
                color: context.palette.onPrimaryContainer,
                size: AppSizes.icon,
              )
            : Text(
                initials,
                key: const Key('home_profile_initials'),
                style: AppTextStyles.label.copyWith(
                  color: context.palette.onPrimaryContainer,
                  fontWeight: FontWeight.w800,
                ),
              ),
      ),
    );
  }
}
