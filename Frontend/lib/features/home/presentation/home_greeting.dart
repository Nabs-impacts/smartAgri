import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/i18n/app_localizations.dart';
import '../../../core/i18n/strings_provider.dart';
import '../../../design_system/app_palette.dart';
import '../../../design_system/tokens.dart';
import '../../auth/domain/user_profile.dart';
import '../../profile/data/me_repository.dart';
import '../domain/home_overview.dart';

class HomeGreeting extends ConsumerWidget {
  const HomeGreeting({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations strings = ref.watch(stringsProvider);
    final String? fullName = ref.watch(
      currentUserProvider.select((UserProfile? user) => user?.fullName),
    );
    final String firstName = firstNameFromFullName(
      fullName,
      fallback: strings.homeNameFallback,
    );
    return Semantics(
      label: strings.homeGreetingSemantic(firstName),
      child: ExcludeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              strings.homeGreeting,
              style: AppTextStyles.title.copyWith(fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: AppSpacing.xs),
            SizedBox(
              width: double.infinity,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  firstName,
                  key: const Key('home_first_name'),
                  maxLines: 1,
                  style: AppTextStyles.displayAccent.copyWith(
                    color: context.palette.secondaryText,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
