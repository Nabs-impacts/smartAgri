import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartagri/core/network/api_exception.dart';
import 'package:smartagri/features/diagnostics/data/diagnostic_watcher.dart';
import 'package:smartagri/features/diagnostics/data/diagnostics_repository.dart';
import 'package:smartagri/features/diagnostics/domain/diagnostic.dart';
import 'package:smartagri/features/diagnostics/domain/diagnostic_status.dart';

Diagnostic diagnosticWith(DiagnosticStatus status) {
  return Diagnostic(
    id: 'diag-1',
    status: status,
    createdAt: DateTime.utc(2026, 10, 24, 10),
  );
}

class FixedDiagnosticsRepository extends DiagnosticsRepository {
  FixedDiagnosticsRepository(this.responses) : super(dio: Dio());

  final List<Object> responses;
  int calls = 0;

  @override
  Future<Diagnostic> get(String id) async {
    final int index = calls < responses.length ? calls : responses.length - 1;
    final Object item = responses[index];
    calls++;
    if (item is ApiException) {
      throw item;
    }
    return item as Diagnostic;
  }
}

class ManualScheduler {
  DateTime current = DateTime.utc(2026, 10, 24, 10);
  final List<Completer<void>> pending = <Completer<void>>[];

  Future<void> wait(Duration duration) {
    final Completer<void> completer = Completer<void>();
    pending.add(completer);
    current = current.add(duration);
    return completer.future;
  }

  void releaseAll() {
    for (final Completer<void> completer in pending) {
      if (!completer.isCompleted) {
        completer.complete();
      }
    }
    pending.clear();
  }

  DiagnosticScheduler get scheduler =>
      DiagnosticScheduler(wait: wait, now: () => current);
}

class ControlledDiagnosticWatcher extends DiagnosticWatcher {
  ControlledDiagnosticWatcher({required super.repository})
    : super(diagnosticId: 'diag-1');

  int runs = 0;
  final Completer<DiagnosticWatchOutcome> pending =
      Completer<DiagnosticWatchOutcome>();

  @override
  Future<DiagnosticWatchOutcome> run({
    void Function(Diagnostic diagnostic)? onUpdate,
  }) {
    runs++;
    if (runs == 1) {
      return Future<DiagnosticWatchOutcome>.value(
        const DiagnosticWatchOutcome(timedOut: true),
      );
    }
    return pending.future;
  }
}

void main() {
  test('stops polling when the provider is disposed', () async {
    final FixedDiagnosticsRepository repository = FixedDiagnosticsRepository(
      <Object>[diagnosticWith(DiagnosticStatus.processing)],
    );
    final ManualScheduler scheduler = ManualScheduler();
    final ProviderContainer container = ProviderContainer(
      overrides: [
        diagnosticsRepositoryProvider.overrideWithValue(repository),
        diagnosticSchedulerProvider.overrideWithValue(scheduler.scheduler),
      ],
    );
    container.listen<AsyncValue<DiagnosticWatchState>>(
      diagnosticWatchProvider('diag-1'),
      (AsyncValue<DiagnosticWatchState>? previous, AsyncValue next) {},
      fireImmediately: true,
    );
    await Future<void>.delayed(Duration.zero);
    expect(repository.calls, 1);

    container.dispose();
    scheduler.releaseAll();
    await Future<void>.delayed(Duration.zero);

    expect(repository.calls, 1);
  });

  test('a second resume during a run is ignored', () async {
    final ControlledDiagnosticWatcher watcher = ControlledDiagnosticWatcher(
      repository: FixedDiagnosticsRepository(<Object>[
        diagnosticWith(DiagnosticStatus.processing),
      ]),
    );
    final ProviderContainer container = ProviderContainer(
      overrides: [
        diagnosticWatcherProvider('diag-1').overrideWithValue(watcher),
      ],
    );
    addTearDown(container.dispose);
    container.listen<AsyncValue<DiagnosticWatchState>>(
      diagnosticWatchProvider('diag-1'),
      (AsyncValue<DiagnosticWatchState>? previous, AsyncValue next) {},
      fireImmediately: true,
    );
    await Future<void>.delayed(Duration.zero);
    expect(
      container.read(diagnosticWatchProvider('diag-1')).value?.timedOut,
      isTrue,
    );
    expect(watcher.runs, 1);

    final DiagnosticWatchController controller = container.read(
      diagnosticWatchProvider('diag-1').notifier,
    );
    final Future<void> first = controller.resume();
    final Future<void> second = controller.resume();

    expect(watcher.runs, 2);
    watcher.pending.complete(const DiagnosticWatchOutcome(timedOut: false));
    await Future.wait(<Future<void>>[first, second]);
  });

  test('a non-network error is exposed as an AsyncError', () async {
    final FixedDiagnosticsRepository repository = FixedDiagnosticsRepository(
      <Object>[
        const ApiException(statusCode: 400, code: 'BAD_REQUEST', message: 'Ko'),
      ],
    );
    final ProviderContainer container = ProviderContainer(
      overrides: [
        diagnosticsRepositoryProvider.overrideWithValue(repository),
        diagnosticSchedulerProvider.overrideWithValue(
          ManualScheduler().scheduler,
        ),
      ],
    );
    addTearDown(container.dispose);
    container.listen<AsyncValue<DiagnosticWatchState>>(
      diagnosticWatchProvider('diag-1'),
      (AsyncValue<DiagnosticWatchState>? previous, AsyncValue next) {},
      fireImmediately: true,
    );
    await Future<void>.delayed(Duration.zero);

    expect(
      container.read(diagnosticWatchProvider('diag-1')),
      isA<AsyncError<DiagnosticWatchState>>(),
    );
  });
}
