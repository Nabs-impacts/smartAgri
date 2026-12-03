import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_palette.dart';
import '../tokens.dart';
import 'app_text_button.dart';

class AppEmptyState extends StatelessWidget {
  const AppEmptyState.full({
    required this.illustration,
    required this.title,
    this.message,
    this.action,
    this.titleKey,
    super.key,
  }) : icon = null,
       actionLabel = null,
       onAction = null,
       actionKey = null,
       compact = false;

  const AppEmptyState.compact({
    required this.icon,
    required this.message,
    this.actionLabel,
    this.onAction,
    this.actionKey,
    super.key,
  }) : illustration = null,
       title = null,
       action = null,
       titleKey = null,
       compact = true;

  final String? illustration;
  final String? title;
  final String? message;
  final IconData? icon;
  final Widget? action;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Key? actionKey;
  final Key? titleKey;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    if (compact) {
      return _CompactEmptyState(
        icon: icon!,
        message: message!,
        actionLabel: actionLabel,
        onAction: onAction,
        actionKey: actionKey,
      );
    }
    return _FullEmptyState(
      illustration: illustration!,
      title: title!,
      titleKey: titleKey,
      message: message,
      action: action,
    );
  }
}

class _FullEmptyState extends StatelessWidget {
  const _FullEmptyState({
    required this.illustration,
    required this.title,
    this.titleKey,
    this.message,
    this.action,
  });

  final String illustration;
  final String title;
  final Key? titleKey;
  final String? message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xl,
        vertical: AppSpacing.xl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SvgPicture.asset(
            illustration,
            width: 160,
            excludeFromSemantics: true,
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            title,
            key: titleKey,
            textAlign: TextAlign.center,
            style: AppTextStyles.title.copyWith(color: palette.ink),
          ),
          if (message != null) ...<Widget>[
            const SizedBox(height: AppSpacing.sm),
            Text(
              message!,
              textAlign: TextAlign.center,
              style: AppTextStyles.body.copyWith(color: palette.muted),
            ),
          ],
          if (action != null) ...<Widget>[
            const SizedBox(height: AppSpacing.lg),
            action!,
          ],
        ],
      ),
    );
  }
}

class _CompactEmptyState extends StatelessWidget {
  const _CompactEmptyState({
    required this.icon,
    required this.message,
    this.actionLabel,
    this.onAction,
    this.actionKey,
  });

  final IconData icon;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Key? actionKey;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    return Row(
      children: <Widget>[
        Icon(icon, color: palette.muted, size: AppSizes.icon),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Text(
            message,
            style: AppTextStyles.body.copyWith(color: palette.muted),
          ),
        ),
        if (actionLabel != null) ...<Widget>[
          const SizedBox(width: AppSpacing.sm),
          AppTextButton(
            key: actionKey,
            label: actionLabel!,
            onPressed: onAction,
            variant: AppTextButtonVariant.primary,
          ),
        ],
      ],
    );
  }
}
