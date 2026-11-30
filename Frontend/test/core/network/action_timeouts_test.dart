import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:smartagri/core/database/app_database.dart';
import 'package:smartagri/core/storage/token_store.dart';
import 'package:smartagri/core/sync/outbox.dart';
import 'package:smartagri/design_system/components/app_button.dart';
import 'package:smartagri/features/auth/data/auth_repository.dart';
import 'package:smartagri/features/auth/domain/auth_session.dart';
import 'package:smartagri/features/auth/presentation/login_controller.dart';
import 'package:smartagri/features/farms/data/farms_repository.dart';
import 'package:smartagri/features/farms/domain/farm.dart';
import 'package:smartagri/features/profile/data/me_repository.dart';
import 'package:smartagri/features/profile/profile_page.dart';

import '../core/storage/fake_token_storage.dart';
import '../features/app_test_utils.dart';
import '../features/farms/farms_test_app.dart';

class NeverLoginAuthRepository extends AuthRepository {
  NeverLoginAuthRepository()
    : super(
        dio: Dio(),
        tokenStore: TokenStore(storage: FakeTokenStorage()),
        onSignedOut: () async {},
      );

  final Completer<AuthSession> loginCompleter = Completer<AuthSession>();

  @override
  Future<AuthSession> login({
    required String phone,
    required String password,
  }) {
    return loginCompleter.future;
  }
}

class NeverWriteFarmsRepository extends LocalFarmsRepository {
  NeverWriteFarmsRepository({
    required super.database,
    required super.outbox,
  });

  final Completer<Farm> createFarmCompleter = Completer<Farm>();
  int createFarmCalls = 0;

  @override
  Future<Farm> createFarm(
    String id,
    String name, {
    String? village,
    int? adminAreaId,
    Object? location = unchanged,
  }) {
    createFarmCalls++;
    return createFarmCompleter.future;
  }
}

void main() {
  testWidgets('a hanging login times out after 45s', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SizedBox.shrink());
    final NeverLoginAuthRepository repository = NeverLoginAuthRepository();
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[
        authRepositoryProvider.overrideWithValue(repository),
      ],
    );
    addTearDown(container.dispose);
    container.listen<LoginState>(
      loginControllerProvider,
      (LoginState? previous, LoginState next) {},
      fireImmediately: true,
    );

    bool finished = false;
    final Future<bool> submit = container
        .read(loginControllerProvider.notifier)
        .submit(phone: '+22790203040', password: 'secret', rememberMe: false)
        .then((bool value) {
          finished = true;
          return value;
        });

    await tester.pump(const Duration(seconds: 44));
    expect(finished, isFalse);
    expect(container.read(loginControllerProvider).loading, isTrue);

    await tester.pump(const Duration(seconds: 2));
    expect(await submit, isFalse);
    expect(finished, isTrue);
    expect(container.read(loginControllerProvider).loading, isFalse);
    expect(container.read(loginControllerProvider).error?.isTimeout, isTrue);
  });

  testWidgets('a hanging local write stops after 15s', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(900, 1600));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final AppDatabase database = inMemoryAppDatabase();
    addTearDown(database.close);
    final NeverWriteFarmsRepository repository = NeverWriteFarmsRepository(
      database: database,
      outbox: Outbox(database),
    );
    final ProviderContainer container = await buildTestContainer(
      meRepository: FakeMeRepository(sampleMeData()),
      database: database,
      farmsRepository: repository,
    );
    final GoRouter router = buildFarmsRouter();
    await tester.pumpWidget(testRouterApp(container, router));
    await tester.pumpAndSettle();
    router.push('/farms/new');
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const Key('farm_name_field')),
      'Ferme test',
    );
    await tester.tap(find.byKey(const Key('farm_save')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('farm_save')));
    await tester.pump();

    await tester.pump(const Duration(seconds: 14));
    expect(find.byKey(const Key('farm_form_error')), findsNothing);

    await tester.pump(const Duration(seconds: 2));
    await tester.pump();

    expect(repository.createFarmCalls, 1);
    expect(find.byKey(const Key('farm_form_error')), findsOneWidget);
    expect(
      find.text('Le serveur met trop de temps à répondre. Réessayez.'),
      findsOneWidget,
    );
    final AppButton save = tester.widget<AppButton>(
      find.byKey(const Key('farm_save')),
    );
    expect(save.onPressed, isNotNull);
  });

  testWidgets('a hanging refresh gesture ends after 20s', (
    WidgetTester tester,
  ) async {
    final FakeMeRepository meRepository = FakeMeRepository(sampleMeData());
    final ProviderContainer container = await buildTestContainer(
      meRepository: meRepository,
    );
    await tester.pumpWidget(testApp(container, const ProfilePage()));
    await tester.pumpAndSettle();

    meRepository.completer = Completer<MeData>();
    final RefreshIndicator indicator = tester.widget<RefreshIndicator>(
      find.byType(RefreshIndicator),
    );
    bool finished = false;
    final Future<void> refresh = indicator.onRefresh().whenComplete(() {
      finished = true;
    });

    await tester.pump(const Duration(seconds: 19));
    expect(finished, isFalse);

    await tester.pump(const Duration(seconds: 2));
    await refresh;
    expect(finished, isTrue);
  });
}
