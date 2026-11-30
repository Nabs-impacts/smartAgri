import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartagri/core/database/stream_async_notifier.dart';

final Provider<Stream<int>> testStreamProvider = Provider<Stream<int>>(
  (Ref ref) => throw UnimplementedError(),
);

class StreamAsyncTestController extends AsyncNotifier<int> {
  @override
  Future<int> build() {
    return watchStreamForAsyncNotifier<int, int>(
      ref: ref,
      stream: ref.watch(testStreamProvider),
      map: (int event) {
        if (event == 13) {
          throw StateError('valeur interdite');
        }
        return event;
      },
      setState: (AsyncValue<int> next) => state = next,
      onEmptyClose: () => -1,
    );
  }
}

final AsyncNotifierProvider<StreamAsyncTestController, int> testAsyncProvider =
    AsyncNotifierProvider<StreamAsyncTestController, int>(
      StreamAsyncTestController.new,
      retry: (int retryCount, Object error) => null,
    );

ProviderContainer buildContainer(Stream<int> stream) {
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      testStreamProvider.overrideWithValue(stream),
    ],
  );
  addTearDown(container.dispose);
  container.listen<AsyncValue<int>>(
    testAsyncProvider,
    (AsyncValue<int>? previous, AsyncValue<int> next) {},
    fireImmediately: true,
  );
  return container;
}

void main() {
  test('exposes the first event then the following ones', () async {
    final StreamController<int> controller = StreamController<int>();
    addTearDown(controller.close);
    final ProviderContainer container = buildContainer(controller.stream);

    controller.add(5);
    expect(await container.read(testAsyncProvider.future), 5);

    controller.add(7);
    await Future<void>.delayed(Duration.zero);
    expect(container.read(testAsyncProvider).value, 7);
  });

  test('uses onEmptyClose when the stream closes without an event', () async {
    final StreamController<int> controller = StreamController<int>();
    final ProviderContainer container = buildContainer(controller.stream);

    await controller.close();
    expect(await container.read(testAsyncProvider.future), -1);
  });

  test('reports a map error raised before the first event', () async {
    final StreamController<int> controller = StreamController<int>();
    addTearDown(controller.close);
    final ProviderContainer container = buildContainer(controller.stream);

    controller.add(13);
    await expectLater(
      container.read(testAsyncProvider.future),
      throwsA(isA<StateError>()),
    );
  });

  test('reports a map error raised after the first event', () async {
    final StreamController<int> controller = StreamController<int>();
    addTearDown(controller.close);
    final ProviderContainer container = buildContainer(controller.stream);

    controller.add(5);
    expect(await container.read(testAsyncProvider.future), 5);

    controller.add(13);
    await Future<void>.delayed(Duration.zero);
    expect(container.read(testAsyncProvider), isA<AsyncError<int>>());
  });

  test('cancels the subscription when the provider is disposed', () async {
    final StreamController<int> controller = StreamController<int>();
    addTearDown(controller.close);
    final ProviderContainer container = buildContainer(controller.stream);

    controller.add(1);
    await container.read(testAsyncProvider.future);
    expect(controller.hasListener, isTrue);

    container.dispose();
    await Future<void>.delayed(Duration.zero);
    expect(controller.hasListener, isFalse);
  });
}
