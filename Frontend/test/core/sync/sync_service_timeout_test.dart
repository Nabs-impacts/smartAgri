import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartagri/core/database/app_database.dart';
import 'package:smartagri/core/sync/sync_service.dart';

import '../network/recording_adapter.dart';

class SyncTimeoutHarness {
  SyncTimeoutHarness(this.database, this.service, this.adapter);

  final AppDatabase database;
  final SyncService service;
  final RecordingAdapter adapter;

  Future<void> close() => database.close();
}

SyncTimeoutHarness buildHarness() {
  final AppDatabase database = inMemoryAppDatabase();
  final RecordingAdapter adapter = RecordingAdapter(
    (RequestOptions options, RecordedRequest request) =>
        Completer<ResponseBody>().future,
  );
  final Dio dio = Dio(BaseOptions(baseUrl: 'http://test.local/api/v1'));
  dio.httpClientAdapter = adapter;
  return SyncTimeoutHarness(
    database,
    SyncService(database: database, dio: dio),
    adapter,
  );
}

void main() {
  testWidgets('syncNow goes offline after 120s and releases the lock', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SizedBox.shrink());
    final SyncTimeoutHarness harness = buildHarness();
    addTearDown(harness.close);

    bool firstDone = false;
    final Future<SyncResult> first = harness.service.syncNow().then((
      SyncResult result,
    ) {
      firstDone = true;
      return result;
    });
    await tester.pump(const Duration(seconds: 119));
    expect(firstDone, isFalse);

    await tester.pump(const Duration(seconds: 2));
    final SyncResult firstResult = await first;
    expect(firstDone, isTrue);
    expect(firstResult.offline, isTrue);

    final Future<SyncResult> second = harness.service.syncNow();
    await tester.pump(const Duration(seconds: 121));
    final SyncResult secondResult = await second;
    expect(secondResult.offline, isTrue);
    expect(harness.adapter.requests.length, greaterThanOrEqualTo(2));
  });
}
