import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<T> watchStreamForAsyncNotifier<S, T>({
  required Ref ref,
  required Stream<S> stream,
  required T Function(S event) map,
  required void Function(AsyncValue<T> next) setState,
  required T Function() onEmptyClose,
  bool Function(T previous, T next)? equals,
}) {
  final Completer<T> initial = Completer<T>();
  T? lastValue;
  bool hasValue = false;
  late final StreamSubscription<S> subscription;
  subscription = stream.listen(
    (S event) {
      final T value;
      try {
        value = map(event);
      } catch (error, stackTrace) {
        if (!initial.isCompleted) {
          initial.completeError(error, stackTrace);
          return;
        }
        if (ref.mounted) {
          setState(AsyncError<T>(error, stackTrace));
        }
        return;
      }
      if (!initial.isCompleted) {
        initial.complete(value);
        lastValue = value;
        hasValue = true;
        return;
      }
      if (equals != null && hasValue && equals(lastValue as T, value)) {
        return;
      }
      lastValue = value;
      hasValue = true;
      if (ref.mounted) {
        setState(AsyncData<T>(value));
      }
    },
    onError: (Object error, StackTrace stackTrace) {
      if (!initial.isCompleted) {
        initial.completeError(error, stackTrace);
        return;
      }
      if (ref.mounted) {
        setState(AsyncError<T>(error, stackTrace));
      }
    },
    onDone: () {
      if (!initial.isCompleted) {
        try {
          initial.complete(onEmptyClose());
        } catch (error, stackTrace) {
          initial.completeError(error, stackTrace);
        }
      }
    },
  );
  ref.onDispose(() {
    unawaited(subscription.cancel());
    if (!initial.isCompleted) {
      initial.future.ignore();
      try {
        initial.complete(onEmptyClose());
      } catch (error, stackTrace) {
        initial.completeError(error, stackTrace);
      }
    }
  });
  return initial.future;
}
