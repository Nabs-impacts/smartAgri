import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/haptics/app_haptics.dart';
import '../../../core/i18n/app_localizations.dart';
import '../../../core/i18n/strings_provider.dart';
import '../../../core/sync/sync_providers.dart';
import '../../../core/sync/sync_status.dart';
import '../../../design_system/app_icons.dart';
import '../../../design_system/app_palette.dart';
import '../../../design_system/components/app_pressable.dart';
import '../../../design_system/tokens.dart';
import '../../sync/sync_format.dart';

class HomeSyncPill extends ConsumerWidget {
  const HomeSyncPill({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations strings = ref.watch(stringsProvider);
    final SyncSnapshot snapshot = ref.watch(syncStatusProvider);
    final bool failed = snapshot.failedCount > 0;
    final bool coveredByBanner =
        failed ||
        snapshot.status == SyncStatus.offline ||
        snapshot.status == SyncStatus.error;
    if (coveredByBanner) {
      return const SizedBox.shrink(key: Key('home_sync_pill_absent'));
    }
    final String label;
    final IconData icon;
    final Color background;
    final Color foreground;
    if (failed) {
      label = strings.moreSyncFailed(snapshot.failedCount);
      icon = AppIcons.warning;
      background = context.palette.dangerContainer;
      foreground = context.palette.onDangerContainer;
    } else if (snapshot.status == SyncStatus.offline) {
      label = strings.syncOffline;
      icon = AppIcons.offline;
      background = context.palette.warningContainer;
      foreground = context.palette.onWarningContainer;
    } else if (snapshot.status == SyncStatus.syncing) {
      label = strings.homeSyncSyncing;
      icon = AppIcons.sync;
      background = context.palette.primaryContainer;
      foreground = context.palette.onPrimaryContainer;
    } else if (snapshot.pendingCount > 0) {
      label = strings.moreSyncPending(snapshot.pendingCount);
      icon = AppIcons.sync;
      background = context.palette.secondaryContainer;
      foreground = context.palette.onSecondaryContainer;
    } else {
      label = strings.homeSyncUpToDate(
        formatLastSync(strings, snapshot.lastSyncAt, DateTime.now()),
      );
      icon = AppIcons.checkCircle;
      background = context.palette.primaryContainer;
      foreground = context.palette.onPrimaryContainer;
    }
    return Align(
      alignment: Alignment.centerLeft,
      child: AppPressable(
        key: const Key('home_sync_pill'),
        borderRadius: AppRadii.pillBorder,
        haptics: AppHapticType.tap,
        semanticLabel: label,
        onTap: failed ? () => context.push('/sync/failed') : null,
        child: Container(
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
              Icon(icon, color: foreground, size: AppSizes.smallIcon),
              const SizedBox(width: AppSpacing.xs),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.caption.copyWith(
                    color: foreground,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
