import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/i18n/app_localizations.dart';
import '../../core/i18n/strings_provider.dart';
import '../../design_system/tokens.dart';
import '../../design_system/app_palette.dart';
import '../../design_system/components/app_screen_bar.dart';
import '../../design_system/app_icons.dart';

enum LegalDocument { terms, privacy }

class LegalPage extends ConsumerWidget {
  const LegalPage({required this.document, super.key});

  final LegalDocument document;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations strings = ref.watch(stringsProvider);
    final String title = document == LegalDocument.terms
        ? strings.legalTermsTitle
        : strings.legalPrivacyTitle;
    final List<String> paragraphs = document == LegalDocument.terms
        ? <String>[strings.legalTermsParagraph1, strings.legalTermsParagraph2]
        : <String>[
            strings.legalPrivacyParagraph1,
            strings.legalPrivacyParagraph2,
          ];

    return Scaffold(
      backgroundColor: context.palette.background,
      appBar: AppScreenBar(title: title),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: context.palette.secondaryContainer,
                  borderRadius: AppRadii.cardBorder,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Icon(
                      AppIcons.info,
                      color: context.palette.accent,
                      size: AppSizes.icon,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        strings.legalProvisionalBanner,
                        style: AppTextStyles.body.copyWith(
                          color: context.palette.accent,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              for (final String paragraph in paragraphs) ...<Widget>[
                Text(paragraph, style: AppTextStyles.body),
                const SizedBox(height: AppSpacing.lg),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
