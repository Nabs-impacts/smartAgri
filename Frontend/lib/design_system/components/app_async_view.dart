import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderOrFamily;

import '../../core/i18n/app_localizations.dart';
import '../../core/network/error_messages.dart';
import '../app_motion.dart';
import '../app_palette.dart';
import '../tokens.dart';
import 'app_button.dart';
import 'app_card.dart';
import 'app_error_banner.dart';
import 'app_skeleton.dart';

class AppAsyncView<T> extends StatefulWidget {
  const AppAsyncView({
    required this.value,
    required this.builder,
    this.loadingBuilder,
    this.errorBuilder,
    this.emptyBuilder,
    this.isEmpty,
    this.onRetry,
    this.provider,
    this.loadingTimeout = const Duration(seconds: 20),
    super.key,
  });

  final AsyncValue<T> value;
  final Widget Function(BuildContext context, T data) builder;
  final WidgetBuilder? loadingBuilder;
  final Widget Function(
    BuildContext context,
    Object error,
    StackTrace? stackTrace,
  )?
  errorBuilder;
  final WidgetBuilder? emptyBuilder;
  final bool Function(T data)? isEmpty;
  final VoidCallback? onRetry;
  final ProviderOrFamily? provider;
  final Duration loadingTimeout;

  @override
  State<AppAsyncView<T>> createState() => _AppAsyncViewState<T>();
}

class _AppAsyncViewState<T> extends State<AppAsyncView<T>> {
  Timer? _timer;
  bool _timedOut = false;

  bool get _isInitialLoading =>
      widget.value.isLoading && !widget.value.hasValue;

  @override
  void initState() {
    super.initState();
    _syncTimer();
  }

  @override
  void didUpdateWidget(covariant AppAsyncView<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_isInitialLoading) {
      _cancelTimer();
      if (_timedOut) {
        _timedOut = false;
      }
      return;
    }
    if (_timer == null && !_timedOut) {
      _startTimer();
    }
  }

  @override
  void dispose() {
    _cancelTimer();
    super.dispose();
  }

  void _syncTimer() {
    if (_isInitialLoading) {
      _startTimer();
    } else {
      _cancelTimer();
    }
  }

  void _startTimer() {
    _cancelTimer();
    _timer = Timer(widget.loadingTimeout, () {
      if (!mounted || !_isInitialLoading) {
        return;
      }
      setState(() => _timedOut = true);
    });
  }

  void _cancelTimer() {
    _timer?.cancel();
    _timer = null;
  }

  void _handleRetry() {
    setState(() => _timedOut = false);
    if (_isInitialLoading) {
      _startTimer();
    }
    if (widget.onRetry != null) {
      widget.onRetry!();
      return;
    }
    if (widget.provider != null) {
      ProviderScope.containerOf(
        context,
        listen: false,
      ).invalidate(widget.provider!);
    }
  }

  AppLocalizations _strings(BuildContext context) {
    final AppLocalizations? localized = Localizations.of<AppLocalizations>(
      context,
      AppLocalizations,
    );
    if (localized != null) {
      return localized;
    }
    final Locale? locale = Localizations.maybeLocaleOf(context);
    final String code = locale?.languageCode == 'en' ? 'en' : 'fr';
    return lookupAppLocalizations(Locale(code));
  }

  Widget _skeleton() {
    return const SkeletonList(count: 3);
  }

  Widget _slowLoadingView(BuildContext context, AppLocalizations strings) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: AppCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                strings.errorSlowLoading,
                key: const Key('async_slow_loading_message'),
                style: AppTextStyles.body.copyWith(color: context.palette.ink),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.lg),
              AppButton(
                key: const Key('async_slow_retry'),
                label: strings.retry,
                onPressed: _handleRetry,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _defaultErrorView(
    BuildContext context,
    AppLocalizations strings,
    Object error,
  ) {
    final String message = localizedErrorMessage(error, strings);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            AppErrorBanner(
              key: const Key('async_error_banner'),
              message: message,
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              key: const Key('async_error_retry'),
              label: strings.retry,
              onPressed: _handleRetry,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations strings = _strings(context);
    final Widget child;
    if (_isInitialLoading) {
      if (_timedOut) {
        child = KeyedSubtree(
          key: const ValueKey<String>('async_slow_loading'),
          child: _slowLoadingView(context, strings),
        );
      } else {
        child = KeyedSubtree(
          key: const ValueKey<String>('async_loading'),
          child: widget.loadingBuilder?.call(context) ?? _skeleton(),
        );
      }
    } else if (widget.value.hasError && !widget.value.hasValue) {
      child = KeyedSubtree(
        key: const ValueKey<String>('async_error'),
        child:
            widget.errorBuilder?.call(
              context,
              widget.value.error!,
              widget.value.stackTrace,
            ) ??
            _defaultErrorView(context, strings, widget.value.error!),
      );
    } else {
      final T data = widget.value.requireValue;
      if (widget.isEmpty?.call(data) ?? false) {
        child = KeyedSubtree(
          key: const ValueKey<String>('async_empty'),
          child: widget.emptyBuilder?.call(context) ?? _skeleton(),
        );
      } else {
        child = KeyedSubtree(
          key: const ValueKey<String>('async_data'),
          child: widget.builder(context, data),
        );
      }
    }
    return AnimatedSwitcher(
      duration: AppMotion.mediumFor(context),
      switchInCurve: AppMotion.enter,
      switchOutCurve: AppMotion.exit,
      child: child,
    );
  }
}
