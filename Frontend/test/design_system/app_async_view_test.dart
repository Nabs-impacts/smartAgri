import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartagri/core/i18n/app_localizations.dart';
import 'package:smartagri/core/network/api_exception.dart';
import 'package:smartagri/design_system/components/app_async_view.dart';

Widget host(Widget child) {
  return MaterialApp(
    locale: const Locale('fr'),
    supportedLocales: const <Locale>[Locale('fr'), Locale('en')],
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    home: Scaffold(body: child),
  );
}

Widget asyncView(
  AsyncValue<String> value, {
  VoidCallback? onRetry,
  Duration loadingTimeout = const Duration(seconds: 20),
}) {
  return AppAsyncView<String>(
    value: value,
    loadingTimeout: loadingTimeout,
    loadingBuilder: (BuildContext context) => const Text('chargement'),
    onRetry: onRetry,
    builder: (BuildContext context, String data) => Text(data),
  );
}

void main() {
  testWidgets('shows the slow loading message after twenty seconds', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(host(asyncView(const AsyncValue<String>.loading())));
    expect(find.text('chargement'), findsOneWidget);

    await tester.pump(const Duration(seconds: 20));
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.byKey(const Key('async_slow_loading_message')), findsOneWidget);
    expect(find.text('Ça prend plus de temps que prévu'), findsOneWidget);
    expect(find.byKey(const Key('async_slow_retry')), findsOneWidget);
  });

  testWidgets('the retry button restarts the loading timeout', (
    WidgetTester tester,
  ) async {
    int retries = 0;
    await tester.pumpWidget(
      host(
        asyncView(
          const AsyncValue<String>.loading(),
          onRetry: () => retries++,
        ),
      ),
    );
    await tester.pump(const Duration(seconds: 21));
    await tester.pump(const Duration(milliseconds: 400));

    await tester.tap(find.byKey(const Key('async_slow_retry')));
    await tester.pump();

    expect(retries, 1);
    expect(find.text('chargement'), findsOneWidget);
  });

  testWidgets('shows a localized error for an ApiException', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      host(
        asyncView(
          AsyncError<String>(ApiException.network(), StackTrace.empty),
        ),
      ),
    );

    expect(
      find.text('Impossible de joindre le serveur. Vérifiez votre connexion internet.'),
      findsOneWidget,
    );
    expect(find.byKey(const Key('async_error_retry')), findsOneWidget);
  });

  testWidgets('shows a generic error for an unexpected exception', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      host(asyncView(AsyncError<String>(StateError('boom'), StackTrace.empty))),
    );

    expect(
      find.text('Une erreur est survenue. Veuillez réessayer.'),
      findsOneWidget,
    );
  });

  testWidgets('cancels the timeout timer when the view is disposed', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(host(asyncView(const AsyncValue<String>.loading())));
    await tester.pump(const Duration(seconds: 5));

    await tester.pumpWidget(host(const SizedBox.shrink()));
  });
}
