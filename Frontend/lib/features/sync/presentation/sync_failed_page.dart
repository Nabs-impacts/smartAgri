import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/i18n/app_localizations.dart';
import '../../../core/i18n/strings_provider.dart';
import '../../../core/network/error_messages.dart';
import '../../../core/sync/outbox.dart';
import '../../../core/sync/sync_providers.dart';
import '../../../core/sync/sync_service.dart';
import '../../../design_system/components/app_async_view.dart';
import '../../../design_system/components/app_button.dart';
import '../../../design_system/app_icons.dart';
import '../../../design_system/components/app_card.dart';
import '../../../design_system/components/app_empty_state.dart';
import '../../../design_system/components/app_screen_bar.dart';
import '../../../design_system/components/app_skeleton.dart';
import '../../../design_system/components/app_text_button.dart';
import '../../../design_system/tokens.dart';
import '../../../design_system/app_palette.dart';

class SyncFailedPage extends ConsumerStatefulWidget {
  const SyncFailedPage({super.key});

  @override
  ConsumerState<SyncFailedPage> createState() => _SyncFailedPageState();
}

class _SyncFailedPageState extends ConsumerState<SyncFailedPage> {
  bool _retryingAll = false;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations strings = ref.watch(stringsProvider);
    final AsyncValue<List<PendingChangeRow>> changes = ref.watch(
      failedChangesProvider,
    );
    return Scaffold(
      backgroundColor: context.palette.background,
      appBar: AppScreenBar(title: strings.syncFailedTitle),
      body: SafeArea(
        child: AppAsyncView<List<PendingChangeRow>>(
          value: changes,
          onRetry: () => ref.invalidate(failedChangesProvider),
          loadingBuilder: (BuildContext context) => const Padding(
            padding: EdgeInsets.all(AppSpacing.xl),
            child: SkeletonList(keyPrefix: 'sync_failed_skeleton'),
          ),
          builder: (BuildContext context, List<PendingChangeRow> rows) =>
              _content(context, strings, rows),
        ),
      ),
    );
  }

  Widget _content(
    BuildContext context,
    AppLocalizations strings,
    List<PendingChangeRow> rows,
  ) {
    if (rows.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: AppCard(
            child: AppEmptyState.compact(
              key: const Key('sync_failed_empty'),
              icon: AppIcons.checkCircle,
              message: strings.syncFailedEmpty,
            ),
          ),
        ),
      );
    }
    return CustomScrollView(
      key: const Key('sync_failed_scroll'),
      slivers: <Widget>[
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.lg,
            AppSpacing.xl,
            AppSpacing.lg,
          ),
          sliver: SliverToBoxAdapter(
            child: SizedBox(
              width: double.infinity,
              child: AppButton(
                key: const Key('sync_failed_retry_all'),
                label: strings.syncRetryAll,
                variant: AppButtonVariant.outlined,
                loading: _retryingAll,
                onPressed: _retryingAll ? null : () => _retryAll(strings),
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
          sliver: SliverList.builder(
            itemCount: rows.length,
            itemBuilder: (BuildContext context, int index) {
              final PendingChangeRow row = rows[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: _FailedChangeTile(
                  key: ValueKey<String>('sync_failed_${row.entity}_${row.id}'),
                  row: row,
                  strings: strings,
                  disabled: _retryingAll,
                ),
              );
            },
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xl)),
      ],
    );
  }

  Future<void> _retryAll(AppLocalizations strings) async {
    if (_retryingAll) {
      return;
    }
    setState(() => _retryingAll = true);
    try {
      await ref
          .read(outboxProvider)
          .retryAllFailed()
          .timeout(localWriteTimeout);
      final SyncResult result = await ref
          .read(syncRunnerProvider)()
          .timeout(networkActionTimeout);
      if (result.error != null && mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(strings.syncErrorBanner)));
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(localizedErrorMessage(error, strings))),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _retryingAll = false);
      }
    }
  }
}

class _FailedChangeTile extends ConsumerStatefulWidget {
  const _FailedChangeTile({
    required this.row,
    required this.strings,
    this.disabled = false,
    super.key,
  });

  final PendingChangeRow row;
  final AppLocalizations strings;
  final bool disabled;

  @override
  ConsumerState<_FailedChangeTile> createState() => _FailedChangeTileState();
}

class _FailedChangeTileState extends ConsumerState<_FailedChangeTile> {
  late final Future<String?> _nameFuture = _loadName();
  bool _busy = false;

  Future<String?> _loadName() async {
    final AppDatabase database = ref.read(appDatabaseProvider);
    if (widget.row.entity == 'farm') {
      return (await database.getFarm(widget.row.id))?.name;
    }
    if (widget.row.entity == 'plot') {
      return (await database.getPlot(widget.row.id))?.name;
    }
    return null;
  }

  String _entityLabel() {
    return widget.row.entity == 'farm'
        ? widget.strings.syncEntityFarm
        : widget.strings.syncEntityPlot;
  }

  String _operationLabel() {
    return widget.row.op == 'delete'
        ? widget.strings.syncOperationDelete
        : widget.strings.syncOperationUpsert;
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations strings = widget.strings;
    final PendingChangeRow row = widget.row;
    final bool actionsDisabled = _busy || widget.disabled;
    final String error = (row.lastError == null || row.lastError!.isEmpty)
        ? strings.syncUnknownError
        : row.lastError!;
    return RepaintBoundary(
      child: AppCard(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    _entityLabel(),
                    style: AppTextStyles.label.copyWith(
                      color: context.palette.muted,
                    ),
                  ),
                ),
                Text(
                  _operationLabel(),
                  style: AppTextStyles.caption.copyWith(
                    color: context.palette.muted,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            FutureBuilder<String?>(
              future: _nameFuture,
              builder: (BuildContext context, AsyncSnapshot<String?> snapshot) {
                final String name = snapshot.data ?? strings.syncDeletedItem;
                return Text(
                  name,
                  key: Key('sync_failed_name_${row.entity}_${row.id}'),
                  style: AppTextStyles.title,
                );
              },
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              error,
              style: AppTextStyles.body.copyWith(color: context.palette.danger),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
                AppTextButton(
                  key: Key('sync_failed_retry_${row.entity}_${row.id}'),
                  label: strings.retry,
                  onPressed: actionsDisabled ? null : _retry,
                ),
                const SizedBox(width: AppSpacing.sm),
                AppTextButton(
                  key: Key('sync_failed_discard_${row.entity}_${row.id}'),
                  label: strings.syncDiscard,
                  variant: AppTextButtonVariant.muted,
                  onPressed: actionsDisabled ? null : _discard,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _retry() async {
    if (_busy || widget.disabled) {
      return;
    }
    setState(() => _busy = true);
    try {
      await ref
          .read(outboxProvider)
          .retryFailed(widget.row.entity, widget.row.id)
          .timeout(localWriteTimeout);
      final SyncResult result = await ref
          .read(syncRunnerProvider)()
          .timeout(networkActionTimeout);
      if (result.error != null && mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(widget.strings.syncErrorBanner)));
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(localizedErrorMessage(error, widget.strings))),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _discard() async {
    if (_busy || widget.disabled) {
      return;
    }
    final PendingChangeRow row = widget.row;
    final AppLocalizations strings = widget.strings;
    setState(() => _busy = true);
    try {
      final bool confirmed = await ref
          .read(appDatabaseProvider)
          .hasServerVersion(row.entity, row.id)
          .timeout(localWriteTimeout);
      if (!mounted) {
        return;
      }
      final String message = row.op == 'delete'
          ? strings.syncDiscardDelete
          : confirmed
          ? strings.syncDiscardConfirmed
          : strings.syncDiscardUnconfirmed;
      final bool? result = await showDialog<bool>(
        context: context,
        builder: (BuildContext dialogContext) {
          return AlertDialog(
            title: Text(strings.syncDiscardTitle),
            content: Text(message),
            actions: <Widget>[
              AppTextButton(
                key: const Key('sync_discard_cancel'),
                label: strings.profileLogoutCancel,
                variant: AppTextButtonVariant.muted,
                onPressed: () => Navigator.of(dialogContext).pop(false),
              ),
              AppTextButton(
                key: const Key('sync_discard_confirm'),
                label: strings.syncDiscardConfirm,
                onPressed: () => Navigator.of(dialogContext).pop(true),
              ),
            ],
          );
        },
      );
      if (result != true || !mounted) {
        return;
      }
      await ref
          .read(outboxProvider)
          .discardFailed(row.entity, row.id)
          .timeout(localWriteTimeout);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(localizedErrorMessage(error, strings))),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }
}
