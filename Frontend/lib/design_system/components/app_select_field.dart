import 'package:flutter/material.dart';

import '../../core/i18n/app_localizations.dart';
import '../app_icons.dart';
import '../app_palette.dart';
import '../tokens.dart';

class AppSelectOption<T> {
  const AppSelectOption({required this.value, required this.label});

  final T value;
  final String label;
}

class AppSelectField<T> extends StatelessWidget {
  const AppSelectField({
    required this.hintText,
    required this.options,
    required this.value,
    required this.onChanged,
    this.errorText,
    this.allowEmpty = false,
    this.emptyLabel,
    this.placeholder,
    this.enabled = true,
    super.key,
  });

  final String hintText;
  final List<AppSelectOption<T>> options;
  final T? value;
  final ValueChanged<T?>? onChanged;
  final String? errorText;
  final bool allowEmpty;
  final String? emptyLabel;
  final String? placeholder;
  final bool enabled;

  bool get _enabled => enabled && onChanged != null;

  AppSelectOption<T>? get _selected {
    for (final AppSelectOption<T> option in options) {
      if (option.value == value) {
        return option;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final bool hasError = errorText != null && errorText!.isNotEmpty;
    final AppSelectOption<T>? selected = _selected;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(
            left: AppSpacing.lg,
            bottom: AppSizes.fieldLabelGap,
          ),
          child: Text(
            hintText,
            style: AppTextStyles.label.copyWith(color: palette.muted),
          ),
        ),
        Semantics(
          button: true,
          enabled: _enabled,
          label: selected?.label ?? placeholder ?? hintText,
          child: Opacity(
            opacity: _enabled ? 1 : AppOpacity.disabled,
            child: Material(
              color: palette.inputFill,
              shape: RoundedRectangleBorder(
                borderRadius: AppRadii.pillBorder,
                side: hasError
                    ? BorderSide(color: palette.danger)
                    : BorderSide.none,
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: _enabled ? () => _open(context) : null,
                child: SizedBox(
                  height: AppSizes.fieldHeight,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xl,
                    ),
                    child: Row(
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            selected?.label ?? placeholder ?? '',
                            style: AppTextStyles.body.copyWith(
                              color: selected == null
                                  ? palette.muted
                                  : palette.ink,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Icon(
                          AppIcons.chevronDown,
                          color: palette.muted,
                          size: AppSizes.icon,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        if (hasError)
          Padding(
            padding: const EdgeInsets.only(
              top: AppSpacing.xs,
              left: AppSpacing.lg,
            ),
            child: Text(
              errorText!,
              style: AppTextStyles.caption.copyWith(color: palette.danger),
            ),
          ),
      ],
    );
  }

  Future<void> _open(BuildContext context) async {
    final AppPalette palette = context.palette;
    final AppLocalizations strings =
        Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        lookupAppLocalizations(const Locale('fr'));
    final _SelectResult<T>? result =
        await showModalBottomSheet<_SelectResult<T>>(
          context: context,
          backgroundColor: palette.surfaceHigh,
          shape: const RoundedRectangleBorder(
            borderRadius: AppRadii.sheetTopBorder,
          ),
          builder: (BuildContext context) {
            return SafeArea(
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.xl,
                      AppSpacing.sm,
                      AppSpacing.xl,
                      AppSpacing.md,
                    ),
                    child: Text(
                      hintText,
                      style: AppTextStyles.title.copyWith(
                        color: context.palette.ink,
                      ),
                    ),
                  ),
                  if (allowEmpty)
                    _OptionTile<T>(
                      label: emptyLabel ?? strings.selectEmptyLabel,
                      selected: value == null,
                      onTap: () =>
                          Navigator.of(context)
                              .pop(const _SelectResult<Never>(null)),
                    ),
                  for (final AppSelectOption<T> option in options)
                    _OptionTile<T>(
                      label: option.label,
                      selected: option.value == value,
                      onTap: () =>
                          Navigator.of(context)
                              .pop(_SelectResult<T>(option.value)),
                    ),
                ],
              ),
            );
          },
        );
    if (result != null) {
      onChanged?.call(result.value);
    }
  }
}

class _OptionTile<T> extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    return Semantics(
      selected: selected,
      button: true,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSizes.touchTarget),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xl,
              vertical: AppSpacing.sm,
            ),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    label,
                    style: AppTextStyles.body.copyWith(
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                      color: selected ? palette.primary : palette.ink,
                    ),
                  ),
                ),
                if (selected)
                  Icon(
                    AppIcons.check,
                    color: palette.primary,
                    size: AppSizes.icon,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SelectResult<T> {
  const _SelectResult(this.value);

  final T? value;
}
