import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartagri/core/database/app_database.dart';
import 'package:smartagri/design_system/components/app_button.dart';
import 'package:smartagri/features/sync/presentation/sync_failed_page.dart';

import '../app_test_utils.dart';

Future<void> seedChange(AppDatabase database) {
  final DateTime at = DateTime.utc(2026, 11, 8, 10);
  return database.putPendingChange(
    PendingChangesCompanion.insert(
      entity: 'farm',
      id: 'f1',
      op: 'upsert',
      payload: '{}',
      clientUpdatedAt: at,
      status: const Value<String>('failed'),
      lastError: const Value<String?>('Refusée par le serveur.'),
      createdAt: at,
    ),
  );
}

Future<ProviderContainer> pumpRecovery(
  WidgetTester tester,
  AppDatabase database,
) async {
  final ProviderContainer container = await buildTestContainer(
    meRepository: FakeMeRepository(sampleMeData()),
    database: database,
    syncRunner: () async {
      await database.markFailed('farm', 'f1', 'Refusée par le serveur.');
      throw StateError('synchronisation');
    },
  );
  await tester.pumpWidget(testApp(container, const SyncFailedPage()));
  await tester.pumpAndSettle();
  return container;
}

void main() {
  testWidgets('a failing retry shows a message and re-enables the button', (
    WidgetTester tester,
  ) async {
    final AppDatabase database = inMemoryAppDatabase();
    addTearDown(database.close);
    await database.upsertFarm('f1', 'Ferme du fleuve');
    await seedChange(database);
    await pumpRecovery(tester, database);

    await tester.tap(find.byKey(const Key('sync_failed_retry_all')));
    await tester.pumpAndSettle();

    expect(
      find.text('Une erreur est survenue. Veuillez réessayer.'),
      findsOneWidget,
    );
    expect(
      tester
          .widget<AppButton>(find.byKey(const Key('sync_failed_retry_all')))
          .onPressed,
      isNotNull,
    );
  });

  testWidgets('a failing single retry keeps the change and re-enables it', (
    WidgetTester tester,
  ) async {
    final AppDatabase database = inMemoryAppDatabase();
    addTearDown(database.close);
    await database.upsertFarm('f1', 'Ferme du fleuve');
    await seedChange(database);
    await pumpRecovery(tester, database);

    await tester.tap(find.byKey(const Key('sync_failed_retry_farm_f1')));
    await tester.pumpAndSettle();

    expect(
      find.text('Une erreur est survenue. Veuillez réessayer.'),
      findsOneWidget,
    );
    expect(find.byKey(const Key('sync_failed_farm_f1')), findsOneWidget);
  });
}
