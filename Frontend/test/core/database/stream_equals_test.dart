import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartagri/core/database/stream_async_notifier.dart';

final Provider<Stream<List<int>>> listStreamProvider =
    Provider<Stream<List<int>>>((Ref ref) => throw UnimplementedError());

class ListEqualsController extends AsyncNotifier<List<int>> {
  @override
  Future<List<int>> build() {
    return watchStreamForAsyncNotifier<List<int>, List<int>>(
      ref: ref,
      stream: ref.watch(listStreamProvider),
      map: (List<int> event) => List<int>.of(event),
      equals: listEquals<int>,
      onEmptyClose: () => <int>[],
      setState: (AsyncValue<List<int>> next) => state = next,
    );
  }
}

final AsyncNotifierProvider<ListEqualsController, List<int>>
listEqualsProvider = AsyncNotifierProvider<ListEqualsController, List<int>>(
  ListEqualsController.new,
  retry: (int retryCount, Object error) => null,
);

void main() {
  test('identical lists do not emit twice and a change does', () async {
    final StreamController<List<int>> controller =
        StreamController<List<int>>();
    addTearDown(controller.close);
    final ProviderContainer container = ProviderContainer(
      overrides: [listStreamProvider.overrideWithValue(controller.stream)],
    );
    addTearDown(container.dispose);
    final List<AsyncValue<List<int>>> values = <AsyncValue<List<int>>>[];
    container.listen<AsyncValue<List<int>>>(listEqualsProvider, (
      AsyncValue<List<int>>? previous,
      AsyncValue<List<int>> next,
    ) {
      values.add(next);
    }, fireImmediately: true);

    controller.add(<int>[1, 2]);
    expect(await container.read(listEqualsProvider.future), <int>[1, 2]);
    final int emitted = values
        .where((AsyncValue<List<int>> v) => v.hasValue)
        .length;

    controller.add(<int>[1, 2]);
    await Future<void>.delayed(Duration.zero);
    expect(
      values.where((AsyncValue<List<int>> v) => v.hasValue).length,
      emitted,
    );

    controller.add(<int>[1, 2, 3]);
    await Future<void>.delayed(Duration.zero);
    expect(
      values.where((AsyncValue<List<int>> v) => v.hasValue).length,
      emitted + 1,
    );
  });
}
