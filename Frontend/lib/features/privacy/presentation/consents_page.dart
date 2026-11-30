import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/i18n/app_localizations.dart';
import '../../../core/i18n/strings_provider.dart';
import '../../../core/network/error_messages.dart';
import '../../../design_system/components/app_button.dart';
import '../../../design_system/components/app_card.dart';
import '../../../design_system/components/app_skeleton.dart';
import '../../../design_system/components/app_error_banner.dart';
import '../../../design_system/components/app_screen_bar.dart';
import '../../../design_system/components/app_text_button.dart';
import '../../../design_system/tokens.dart';
import '../../../design_system/app_palette.dart';
import '../../auth/domain/consent_choice.dart';
import '../data/privacy_providers.dart';
import '../data/privacy_repository.dart';

class ConsentsPage extends ConsumerStatefulWidget {
  const ConsentsPage({super.key});

  @override
  ConsumerState<ConsentsPage> createState() => _ConsentsPageState();
}

class _ConsentsPageState extends ConsumerState<ConsentsPage> {
  String? _updateError;
  bool _pending = false;

  ConsentRecord? _record(List<ConsentRecord> records, ConsentType type) {
    for (final ConsentRecord record in records) {
      if (record.type == type) {
        return record;
      }
    }
    return null;
  }

  Future<void> _set(ConsentType type, bool accepted) async {
    if (_pending) {
      return;
    }
    final AppLocalizations strings = ref.read(stringsProvider);
    setState(() {
      _pending = true;
      _updateError = null;
    });
    try {
      await ref
          .read(consentsProvider.notifier)
          .set(type, accepted)
          .timeout(networkActionTimeout);
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _updateError = localizedErrorMessage(error, strings);
      });
    } finally {
      if (mounted) {
        setState(() => _pending = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations strings = ref.watch(stringsProvider);
    final AsyncValue<List<ConsentRecord>> consents = ref.watch(
      consentsProvider,
    );

    return Scaffold(
      backgroundColor: context.palette.background,
      appBar: AppScreenBar(title: strings.profilePrivacyConsents),
      body: SafeArea(
        child: consents.when(
          loading: () => const Padding(
            padding: EdgeInsets.all(AppSpacing.xl),
            child: SkeletonList(
              count: 4,
              itemHeight: 72,
              tile: false,
              keyPrefix: 'consents_skeleton',
            ),
          ),
          error: (Object error, StackTrace stackTrace) => _error(strings),
          data: (List<ConsentRecord> records) => _content(strings, records),
        ),
      ),
    );
  }

  Widget _error(AppLocalizations strings) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: AppCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                strings.privacyConsentsLoadError,
                style: AppTextStyles.body,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.lg),
              AppButton(
                key: const Key('privacy_retry'),
                label: strings.retry,
                onPressed: () => ref.invalidate(consentsProvider),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _content(AppLocalizations strings, List<ConsentRecord> records) {
    final ConsentRecord? terms = _record(records, ConsentType.terms);
    final ConsentRecord? privacy = _record(records, ConsentType.privacy);
    final ConsentRecord? dataSharing = _record(
      records,
      ConsentType.dataSharingGov,
    );
    final ConsentRecord? research = _record(records, ConsentType.research);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.xl),
      children: <Widget>[
        if (_updateError != null) ...<Widget>[
          AppErrorBanner(
            key: const Key('privacy_update_error'),
            message: _updateError!,
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
        _ReadOnlyRow(
          key: const Key('privacy_terms'),
          title: strings.legalTermsTitle,
          accepted: terms?.accepted ?? false,
          acceptedLabel: strings.privacyAccepted,
          rejectedLabel: strings.privacyNotAccepted,
          readKey: const Key('privacy_terms_read'),
          readLabel: strings.readAction,
          onRead: () => context.push('/legal/terms'),
        ),
        const SizedBox(height: AppSpacing.md),
        _ReadOnlyRow(
          key: const Key('privacy_policy'),
          title: strings.legalPrivacyTitle,
          accepted: privacy?.accepted ?? false,
          acceptedLabel: strings.privacyAccepted,
          rejectedLabel: strings.privacyNotAccepted,
          readKey: const Key('privacy_policy_read'),
          readLabel: strings.readAction,
          onRead: () => context.push('/legal/privacy'),
        ),
        const SizedBox(height: AppSpacing.md),
        _SwitchRow(
          key: const Key('privacy_data'),
          title: strings.privacyDataSharingLabel,
          value: dataSharing?.accepted ?? false,
          switchKey: const Key('privacy_data_switch'),
          onChanged: _pending
              ? null
              : (bool value) => _set(ConsentType.dataSharingGov, value),
        ),
        const SizedBox(height: AppSpacing.md),
        _SwitchRow(
          key: const Key('privacy_research'),
          title: strings.privacyResearchLabel,
          value: research?.accepted ?? false,
          switchKey: const Key('privacy_research_switch'),
          onChanged: _pending
              ? null
              : (bool value) => _set(ConsentType.research, value),
        ),
      ],
    );
  }
}

class _ReadOnlyRow extends StatelessWidget {
  const _ReadOnlyRow({
    required this.title,
    required this.accepted,
    required this.acceptedLabel,
    required this.rejectedLabel,
    required this.readKey,
    required this.readLabel,
    required this.onRead,
    super.key,
  });

  final String title;
  final bool accepted;
  final String acceptedLabel;
  final String rejectedLabel;
  final Key readKey;
  final String readLabel;
  final VoidCallback onRead;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(title, style: AppTextStyles.body),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  accepted ? acceptedLabel : rejectedLabel,
                  style: AppTextStyles.caption.copyWith(
                    color: accepted
                        ? context.palette.primary
                        : context.palette.muted,
                  ),
                ),
              ],
            ),
          ),
          AppTextButton(
            key: readKey,
            label: readLabel,
            variant: AppTextButtonVariant.muted,
            onPressed: onRead,
          ),
        ],
      ),
    );
  }
}

class _SwitchRow extends StatelessWidget {
  const _SwitchRow({
    required this.title,
    required this.value,
    required this.switchKey,
    required this.onChanged,
    super.key,
  });

  final String title;
  final bool value;
  final Key switchKey;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: <Widget>[
          Expanded(child: Text(title, style: AppTextStyles.body)),
          Switch(
            key: switchKey,
            value: value,
            activeThumbColor: context.palette.primary,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
