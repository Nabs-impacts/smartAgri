import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/haptics/app_haptics.dart';
import '../../core/i18n/app_localizations.dart';
import '../../core/i18n/strings_provider.dart';
import '../app_icons.dart';
import '../app_palette.dart';
import '../tokens.dart';

class AppScreenBar extends ConsumerWidget implements PreferredSizeWidget {
  const AppScreenBar({
    required this.title,
    this.actions,
    this.showHome = false,
    this.homeLocation = '/home',
    super.key,
  });

  final String title;
  final List<Widget>? actions;
  final bool showHome;
  final String homeLocation;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations strings = ref.watch(stringsProvider);
    return AppBar(
      automaticallyImplyLeading: false,
      leadingWidth: AppSizes.touchTarget,
      titleSpacing: AppSpacing.none,
      leading: _ScreenBarAction(
        key: const Key('screen_bar_back'),
        icon: AppIcons.chevronLeft,
        tooltip: strings.back,
        onPressed: () {
          AppHaptics.trigger(AppHapticType.tap);
          if (context.canPop()) {
            context.pop();
          } else {
            context.go(homeLocation);
          }
        },
      ),
      title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
      actions: <Widget>[
        if (showHome)
          _ScreenBarAction(
            key: const Key('screen_bar_home'),
            icon: AppIcons.home,
            tooltip: strings.navHome,
            onPressed: () {
              AppHaptics.trigger(AppHapticType.tap);
              context.go(homeLocation);
            },
          ),
        ...?actions,
      ],
    );
  }
}

class _ScreenBarAction extends StatelessWidget {
  const _ScreenBarAction({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    super.key,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(icon),
      color: context.palette.ink,
      tooltip: tooltip,
      onPressed: onPressed,
    );
  }
}
