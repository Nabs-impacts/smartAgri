import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/config/app_config.dart';
import '../../../core/i18n/app_localizations.dart';
import '../../../core/i18n/strings_provider.dart';
import '../../../core/network/api_error_messages.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/error_messages.dart';
import '../../../design_system/components/app_button.dart';
import '../../../design_system/components/app_card.dart';
import '../../../design_system/components/app_error_banner.dart';
import '../../../design_system/components/gonata_logo.dart';
import '../../../design_system/components/app_photo_tile.dart';
import '../../../design_system/components/app_progress_bar.dart';
import '../../../design_system/components/app_screen_bar.dart';
import '../../../design_system/components/app_status_chip.dart';
import '../../../design_system/tokens.dart';
import '../../../design_system/app_palette.dart';
import '../data/diagnostic_watcher.dart';
import '../data/diagnostics_history_provider.dart';
import '../data/diagnostics_repository.dart';
import '../domain/diagnostic.dart';
import '../domain/diagnostic_media.dart';
import '../domain/diagnostic_status.dart';
import '../domain/prediction.dart';
import '../domain/recommendation_info.dart';
import '../domain/severity.dart';
import 'recommendation_feedback.dart';
import '../../../design_system/app_icons.dart';

final Provider<bool> diagnosticDemoBannerProvider = Provider<bool>(
  (Ref ref) => AppConfig.diagnosticDemoBanner,
);

class DiagnosticResultPage extends ConsumerStatefulWidget {
  const DiagnosticResultPage({required this.diagnosticId, super.key});

  final String diagnosticId;

  @override
  ConsumerState<DiagnosticResultPage> createState() =>
      _DiagnosticResultPageState();
}

class _DiagnosticResultPageState extends ConsumerState<DiagnosticResultPage> {
  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations strings = ref.watch(stringsProvider);
    final AsyncValue<DiagnosticWatchState> watch = ref.watch(
      diagnosticWatchProvider(widget.diagnosticId),
    );
    final DiagnosticWatchState? state = watch.value;
    final Diagnostic? diagnostic = state?.diagnostic;
    final String? inferenceSource = diagnostic?.inferenceSource;
    final bool ai = inferenceSource != null && inferenceSource != 'stub';
    final bool demo = !ai && ref.watch(diagnosticDemoBannerProvider);
    return Scaffold(
      backgroundColor: context.palette.background,
      appBar: AppScreenBar(
        title: strings.diagnosticResultTitle,
        showHome: true,
        actions: <Widget>[
          PopupMenuButton<String>(
            key: const Key('diagnostic_result_actions'),
            enabled: !_busy,
            icon: const Icon(AppIcons.more),
            onSelected: (String value) {
              if (_busy) {
                return;
              }
              if (value == 'delete') {
                _confirmDelete(strings);
              }
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              PopupMenuItem<String>(
                value: 'delete',
                enabled: !_busy,
                child: Text(strings.diagnosticDelete),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          key: const Key('diagnostic_result_scroll'),
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.lg,
            AppSpacing.xl,
            AppSpacing.xl,
          ),
          children: <Widget>[
            if (ai) ...<Widget>[
              _AiBanner(
                key: const Key('diagnostic_ai_banner'),
                strings: strings,
              ),
              const SizedBox(height: AppSpacing.lg),
            ] else if (demo) ...<Widget>[
              _DemoBanner(
                key: const Key('diagnostic_demo_banner'),
                strings: strings,
              ),
              const SizedBox(height: AppSpacing.lg),
            ],
            if (watch.hasError)
              _FailureView(
                strings: strings,
                error: watch.error,
                onRetry: _retry,
              )
            else if (state?.timedOut == true)
              _TimeoutView(
                strings: strings,
                onRefresh: () => ref
                    .read(diagnosticWatchProvider(widget.diagnosticId).notifier)
                    .resume(),
              )
            else if (diagnostic == null ||
                diagnostic.status == DiagnosticStatus.pending ||
                diagnostic.status == DiagnosticStatus.processing)
              _ProcessingView(strings: strings, diagnostic: diagnostic)
            else if (diagnostic.status == DiagnosticStatus.needsReview)
              _ExpertView(strings: strings, diagnostic: diagnostic)
            else if (diagnostic.status == DiagnosticStatus.failed)
              _FailureView(
                strings: strings,
                message: diagnostic.error,
                errorCode: diagnostic.errorCode,
                onRetry: _retry,
              )
            else
              _DoneView(strings: strings, diagnostic: diagnostic),
          ],
        ),
      ),
    );
  }

  Future<void> _retry() async {
    if (_busy) {
      return;
    }
    final AppLocalizations strings = ref.read(stringsProvider);
    final DiagnosticWatchState? current = ref
        .read(diagnosticWatchProvider(widget.diagnosticId))
        .value;
    final Diagnostic? diagnostic = current?.diagnostic;
    if (diagnostic != null && diagnostic.status == DiagnosticStatus.failed) {
      setState(() => _busy = true);
      try {
        await ref
            .read(diagnosticsRepositoryProvider)
            .retry(widget.diagnosticId)
            .timeout(networkActionTimeout);
      } catch (error) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(localizedErrorMessage(error, strings))),
          );
        }
        return;
      } finally {
        if (mounted) {
          setState(() => _busy = false);
        }
      }
    }
    if (mounted) {
      ref.invalidate(diagnosticWatchProvider(widget.diagnosticId));
    }
  }

  Future<void> _confirmDelete(AppLocalizations strings) async {
    if (_busy) {
      return;
    }
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(strings.diagnosticDeleteTitle),
          content: Text(strings.diagnosticDeleteMessage),
          actions: <Widget>[
            AppButton(
              key: const Key('diagnostic_delete_cancel'),
              label: strings.cancel,
              variant: AppButtonVariant.outlined,
              size: AppButtonSize.compact,
              onPressed: () => Navigator.of(dialogContext).pop(false),
            ),
            AppButton(
              key: const Key('diagnostic_delete_confirm'),
              label: strings.diagnosticDelete,
              size: AppButtonSize.compact,
              onPressed: () => Navigator.of(dialogContext).pop(true),
            ),
          ],
        );
      },
    );
    if (confirmed != true || !mounted || _busy) {
      return;
    }
    setState(() => _busy = true);
    try {
      await ref
          .read(diagnosticsRepositoryProvider)
          .delete(widget.diagnosticId)
          .timeout(networkActionTimeout);
      ref.invalidate(diagnosticsHistoryProvider);
      if (mounted) {
        if (context.canPop()) {
          context.pop();
        } else {
          context.go('/home');
        }
      }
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

class _DemoBanner extends StatelessWidget {
  const _DemoBanner({required this.strings, super.key});

  final AppLocalizations strings;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: context.palette.primaryContainer,
        borderRadius: AppRadii.smallBorder,
      ),
      child: Row(
        children: <Widget>[
          Icon(
            AppIcons.info,
            color: context.palette.primary,
            size: AppSizes.icon,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              strings.diagnosticDemoBanner,
              style: AppTextStyles.body.copyWith(
                color: context.palette.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AiBanner extends StatelessWidget {
  const _AiBanner({required this.strings, super.key});

  final AppLocalizations strings;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: context.palette.secondaryContainer,
        borderRadius: AppRadii.smallBorder,
      ),
      child: Row(
        children: <Widget>[
          Icon(
            AppIcons.info,
            color: context.palette.secondary,
            size: AppSizes.icon,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              strings.diagnosticAiBanner,
              style: AppTextStyles.body.copyWith(
                color: context.palette.secondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PulsingLogo extends StatefulWidget {
  const _PulsingLogo();

  @override
  State<_PulsingLogo> createState() => _PulsingLogoState();
}

class _PulsingLogoState extends State<_PulsingLogo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    _scale = TweenSequence<double>(<TweenSequenceItem<double>>[
      TweenSequenceItem<double>(
        tween: Tween<double>(
          begin: 1,
          end: 1.08,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 50,
      ),
      TweenSequenceItem<double>(
        tween: Tween<double>(
          begin: 1.08,
          end: 1,
        ).chain(CurveTween(curve: Curves.easeIn)),
        weight: 50,
      ),
    ]).animate(_controller);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scale,
      child: const GonataLogo.symbol(size: 72),
    );
  }
}

class _ProcessingView extends StatelessWidget {
  const _ProcessingView({required this.strings, this.diagnostic});

  final AppLocalizations strings;
  final Diagnostic? diagnostic;

  @override
  Widget build(BuildContext context) {
    final List<DiagnosticMedia> medias =
        diagnostic?.medias ?? <DiagnosticMedia>[];
    return Column(
      children: <Widget>[
        const SizedBox(height: AppSpacing.xxl),
        const _PulsingLogo(),
        const SizedBox(height: AppSpacing.xl),
        Text(
          strings.diagnosticProcessing,
          key: const Key('diagnostic_processing'),
          style: AppTextStyles.title,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          strings.diagnosticProcessingHint,
          style: AppTextStyles.body.copyWith(color: context.palette.muted),
          textAlign: TextAlign.center,
        ),
        if (medias.isNotEmpty) ...<Widget>[
          const SizedBox(height: AppSpacing.xl),
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.md,
            alignment: WrapAlignment.center,
            children: <Widget>[
              for (final DiagnosticMedia media in medias)
                AppPhotoTile(
                  key: Key('diagnostic_result_media_${media.id}'),
                  size: 88,
                  image: media.url == null || media.url!.isEmpty
                      ? null
                      : NetworkImage(media.url!),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _DoneView extends StatelessWidget {
  const _DoneView({required this.strings, required this.diagnostic});

  final AppLocalizations strings;
  final Diagnostic diagnostic;

  @override
  Widget build(BuildContext context) {
    final Prediction? main = _mainPrediction(diagnostic);
    final bool isHealthy = main?.label.kind == 'healthy';
    final double? confidence = diagnostic.confidence ?? main?.confidence;
    final List<Prediction> others = diagnostic.predictions
        .where(
          (Prediction prediction) =>
              prediction.rank >= 2 && prediction.rank <= 3,
        )
        .toList();
    final RecommendationInfo? recommendation = diagnostic.recommendation;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: Text(
                      main?.label.name ?? strings.diagnosticHealthy,
                      key: const Key('diagnostic_main_label'),
                      style: AppTextStyles.title,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  _severityChip(strings, diagnostic, isHealthy),
                ],
              ),
              if (confidence != null) ...<Widget>[
                const SizedBox(height: AppSpacing.lg),
                Text(
                  strings.diagnosticConfidence(_percent(confidence)),
                  key: const Key('diagnostic_confidence'),
                  style: AppTextStyles.label,
                ),
                const SizedBox(height: AppSpacing.sm),
                AppProgressBar(value: confidence),
              ],
            ],
          ),
        ),
        if (others.isNotEmpty) ...<Widget>[
          const SizedBox(height: AppSpacing.xl),
          Text(
            strings.diagnosticOtherPossibilities,
            style: AppTextStyles.title,
          ),
          const SizedBox(height: AppSpacing.md),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                for (int index = 0; index < others.length; index++) ...<Widget>[
                  if (index > 0) const SizedBox(height: AppSpacing.lg),
                  Text(others[index].label.name, style: AppTextStyles.label),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    strings.diagnosticConfidence(
                      _percent(others[index].confidence),
                    ),
                    style: AppTextStyles.caption.copyWith(
                      color: context.palette.muted,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  AppProgressBar(
                    value: others[index].confidence,
                    color: context.palette.secondary,
                  ),
                ],
              ],
            ),
          ),
        ],
        if (recommendation != null && recommendation.isPublished) ...<Widget>[
          const SizedBox(height: AppSpacing.xl),
          Text(strings.diagnosticAdvice, style: AppTextStyles.title),
          const SizedBox(height: AppSpacing.md),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(recommendation.title, style: AppTextStyles.title),
                const SizedBox(height: AppSpacing.sm),
                Text(recommendation.body, style: AppTextStyles.body),
                ..._stepSections(strings, recommendation),
                const SizedBox(height: AppSpacing.lg),
                RecommendationFeedbackPanel(
                  recommendationId: recommendation.id,
                  keyPrefix: 'diagnostic',
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.xl),
        Text(
          strings.diagnosticTechnician,
          key: const Key('diagnostic_technician'),
          style: AppTextStyles.caption.copyWith(color: context.palette.muted),
        ),
      ],
    );
  }

  List<Widget> _stepSections(
    AppLocalizations strings,
    RecommendationInfo recommendation,
  ) {
    const List<String> categories = <String>[
      'cultural',
      'biological',
      'chemical',
      'prevention',
    ];
    final List<Widget> widgets = <Widget>[];
    for (final String category in categories) {
      final List<RecommendationStep> steps = recommendation.steps
          .where(
            (RecommendationStep step) =>
                step.category == category && step.text.isNotEmpty,
          )
          .toList();
      if (steps.isEmpty) {
        continue;
      }
      widgets.add(const SizedBox(height: AppSpacing.lg));
      widgets.add(
        Text(_categoryTitle(strings, category), style: AppTextStyles.label),
      );
      for (final RecommendationStep step in steps) {
        widgets.add(const SizedBox(height: AppSpacing.xs));
        widgets.add(
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text('•  ', style: AppTextStyles.body),
              Expanded(child: Text(step.text, style: AppTextStyles.body)),
            ],
          ),
        );
      }
    }
    return widgets;
  }
}

class _ExpertView extends StatelessWidget {
  const _ExpertView({required this.strings, required this.diagnostic});

  final AppLocalizations strings;
  final Diagnostic diagnostic;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Icon(
                    AppIcons.verified,
                    color: context.palette.secondary,
                    size: AppSizes.icon,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      strings.diagnosticExpertReview,
                      key: const Key('diagnostic_expert_review'),
                      style: AppTextStyles.title,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                strings.diagnosticProvisional,
                style: AppTextStyles.caption.copyWith(
                  color: context.palette.muted,
                ),
              ),
              for (final Prediction prediction
                  in diagnostic.predictions) ...<Widget>[
                const SizedBox(height: AppSpacing.lg),
                Text(prediction.label.name, style: AppTextStyles.label),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  strings.diagnosticConfidence(_percent(prediction.confidence)),
                  style: AppTextStyles.caption.copyWith(
                    color: context.palette.muted,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                AppProgressBar(
                  value: prediction.confidence,
                  color: context.palette.secondary,
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        Text(
          strings.diagnosticTechnician,
          key: const Key('diagnostic_technician'),
          style: AppTextStyles.caption.copyWith(color: context.palette.muted),
        ),
      ],
    );
  }
}

class _FailureView extends StatelessWidget {
  const _FailureView({
    required this.strings,
    required this.onRetry,
    this.error,
    this.message,
    this.errorCode,
  });

  final AppLocalizations strings;
  final Object? error;
  final String? message;
  final String? errorCode;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final String? code = error is ApiException
        ? (error! as ApiException).code
        : errorCode;
    final String? localized = code == null
        ? null
        : apiErrorMessageForCode(code, strings);
    final String text = error is ApiException
        ? apiErrorMessage(error! as ApiException, strings)
        : localized ??
              (message != null && message!.isNotEmpty
                  ? message!
                  : strings.diagnosticFailed);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        AppErrorBanner(key: const Key('diagnostic_failed'), message: text),
        const SizedBox(height: AppSpacing.lg),
        AppButton(
          key: const Key('diagnostic_retry'),
          label: strings.retry,
          onPressed: onRetry,
        ),
        const SizedBox(height: AppSpacing.sm),
        AppButton(
          key: const Key('diagnostic_new_after_failure'),
          label: strings.diagnosticNewDiagnostic,
          variant: AppButtonVariant.outlined,
          onPressed: () => context.push('/diagnostic/new'),
        ),
      ],
    );
  }
}

class _TimeoutView extends StatelessWidget {
  const _TimeoutView({required this.strings, required this.onRefresh});

  final AppLocalizations strings;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        AppCard(
          child: Column(
            children: <Widget>[
              Icon(AppIcons.clock, color: context.palette.secondary, size: 32),
              const SizedBox(height: AppSpacing.md),
              Text(
                strings.diagnosticTimeout,
                key: const Key('diagnostic_timeout'),
                style: AppTextStyles.title,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        AppButton(
          key: const Key('diagnostic_refresh'),
          label: strings.diagnosticRefresh,
          onPressed: onRefresh,
        ),
      ],
    );
  }
}

Prediction? _mainPrediction(Diagnostic diagnostic) {
  for (final Prediction prediction in diagnostic.predictions) {
    if (prediction.rank == 1) {
      return prediction;
    }
  }
  if (diagnostic.predictions.isNotEmpty) {
    return diagnostic.predictions.first;
  }
  return null;
}

Widget _severityChip(
  AppLocalizations strings,
  Diagnostic diagnostic,
  bool isHealthy,
) {
  if (isHealthy) {
    return AppStatusChip(
      key: const Key('diagnostic_healthy_chip'),
      label: strings.diagnosticHealthy,
      variant: AppStatusChipVariant.success,
    );
  }
  final Severity? severity = diagnostic.severity;
  if (severity == null) {
    return const SizedBox.shrink();
  }
  switch (severity) {
    case Severity.low:
      return AppStatusChip(
        label: strings.diagnosticSeverityLow,
        variant: AppStatusChipVariant.success,
      );
    case Severity.medium:
      return AppStatusChip(
        label: strings.diagnosticSeverityMedium,
        variant: AppStatusChipVariant.warning,
      );
    case Severity.high:
      return AppStatusChip(
        label: strings.diagnosticSeverityHigh,
        variant: AppStatusChipVariant.danger,
      );
  }
}

String _categoryTitle(AppLocalizations strings, String category) {
  switch (category) {
    case 'cultural':
      return strings.diagnosticStepCultural;
    case 'biological':
      return strings.diagnosticStepBiological;
    case 'chemical':
      return strings.diagnosticStepChemical;
    case 'prevention':
      return strings.diagnosticStepPrevention;
    default:
      return category;
  }
}

String _percent(double value) {
  final double percent = value * 100;
  if (percent == percent.roundToDouble()) {
    return percent.toInt().toString();
  }
  return percent.toStringAsFixed(1).replaceAll('.', ',');
}
