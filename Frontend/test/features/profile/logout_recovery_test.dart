import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../app_test_utils.dart';
import '../profile/profile_page_test.dart' show pumpProfile;

class FailingLogoutAuthRepository extends RecordingAuthRepository {
  int calls = 0;

  @override
  Future<void> logout() async {
    calls++;
    throw StateError('deconnexion');
  }
}

void main() {
  testWidgets('a failing logout shows a message and can be retried', (
    WidgetTester tester,
  ) async {
    final FailingLogoutAuthRepository auth = FailingLogoutAuthRepository();
    await pumpProfile(
      tester,
      FakeMeRepository(sampleMeData()),
      authRepository: auth,
    );

    Future<void> confirmLogout() async {
      await tester.scrollUntilVisible(
        find.byKey(const Key('profile_logout')),
        500,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('profile_logout')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('profile_logout_confirm')));
      await tester.pumpAndSettle();
    }

    await confirmLogout();

    expect(auth.calls, 1);
    expect(
      find.text('Une erreur est survenue. Veuillez réessayer.'),
      findsOneWidget,
    );

    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    await confirmLogout();

    expect(auth.calls, 2);
  });
}
