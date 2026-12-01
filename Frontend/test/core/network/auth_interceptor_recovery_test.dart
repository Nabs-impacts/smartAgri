import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartagri/core/network/auth_interceptor.dart';
import 'package:smartagri/core/session/session_events.dart';
import 'package:smartagri/core/storage/token_store.dart';

import '../storage/fake_token_storage.dart';
import 'fake_http_adapter.dart';

class ThrowingTokenStorage implements TokenStorage {
  @override
  Future<String?> read(String key) async {
    throw StateError('stockage indisponible');
  }

  @override
  Future<void> write(String key, String value) async {
    throw StateError('stockage indisponible');
  }

  @override
  Future<void> delete(String key) async {
    throw StateError('stockage indisponible');
  }
}

Dio buildDio(FakeHttpAdapter adapter) {
  return Dio(BaseOptions(baseUrl: 'http://test.local'))
    ..httpClientAdapter = adapter;
}

void main() {
  test('a failing token store does not block the request', () async {
    final TokenStore store = TokenStore(storage: ThrowingTokenStorage());
    final SessionEvents events = SessionEvents();
    addTearDown(events.dispose);
    final FakeHttpAdapter adapter = FakeHttpAdapter((
      RequestOptions options,
    ) async {
      return jsonResponse(200, <String, dynamic>{'ok': true});
    });
    final Dio refreshDio = buildDio(adapter);
    final Dio api = buildDio(adapter);
    api.interceptors.add(
      AuthInterceptor(
        dio: api,
        refreshDio: refreshDio,
        tokenStore: store,
        events: events,
      ),
    );

    final Response<dynamic> response = await api.get<dynamic>('/items');

    expect(response.statusCode, 200);
    expect(adapter.requests.single.path, '/items');
    expect(adapter.requests.single.authorization, isNull);
  });

  testWidgets('a refresh that never answers ends the request after 20s', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SizedBox.shrink());
    final FakeTokenStorage storage = FakeTokenStorage();
    final TokenStore store = TokenStore(storage: storage);
    await store.save('old-access', 'old-refresh', 3600, remember: true);
    final SessionEvents events = SessionEvents();
    addTearDown(events.dispose);
    final Completer<ResponseBody> refresh = Completer<ResponseBody>();

    final FakeHttpAdapter adapter = FakeHttpAdapter((
      RequestOptions options,
    ) async {
      if (options.path == '/auth/refresh') {
        return refresh.future;
      }
      return errorResponse(401, 'UNAUTHORIZED', 'Jeton expiré.');
    });
    final Dio refreshDio = buildDio(adapter);
    final Dio api = buildDio(adapter);
    api.interceptors.add(
      AuthInterceptor(
        dio: api,
        refreshDio: refreshDio,
        tokenStore: store,
        events: events,
      ),
    );

    bool failed = false;
    final Future<Object?> request = api
        .get<dynamic>('/items')
        .then<Object?>(
          (Response<dynamic> response) => response,
          onError: (Object error) {
            failed = true;
            return error;
          },
        );
    await tester.pump(const Duration(seconds: 19));
    expect(failed, isFalse);

    await tester.pump(const Duration(seconds: 2));
    final Object? result = await request;
    expect(failed, isTrue);
    expect(result, isA<DioException>());
    expect(
      adapter.requests.where((RequestSnapshot r) => r.path == '/items'),
      hasLength(1),
    );
    final AuthTokens? tokens = await store.read();
    expect(tokens?.accessToken, 'old-access');
  });
}
