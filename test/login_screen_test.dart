
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:robspace_mobile/screens/login_screen.dart';

void main() {
  Widget createTestWidget() {
    return const MaterialApp(
      home: LoginScreen(),
    );
  }

  group('LoginScreen Widget Tests', () {
    testWidgets('Menampilkan halaman login ROBSPACE', (tester) async {
      await tester.pumpWidget(createTestWidget());

      expect(find.text('ROBSPACE'), findsOneWidget);
      expect(find.text('Welcome back!'), findsOneWidget);
      expect(
        find.text('Your next unforgettable experience.'),
        findsOneWidget,
      );
      expect(find.text('Masuk ke akun ROBSPACE kamu.'), findsOneWidget);
    });

    testWidgets('Menampilkan logo ROBSPACE', (tester) async {
      await tester.pumpWidget(createTestWidget());

      final logo = find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName ==
                'images/robspace_logo.jpg',
      );

      expect(logo, findsOneWidget);
    });

    testWidgets('Menampilkan input email dan password', (tester) async {
      await tester.pumpWidget(createTestWidget());

      expect(find.byType(TextField), findsNWidgets(2));
      expect(find.text('Email'), findsNWidgets(2));
      expect(find.text('Password'), findsNWidgets(2));
    });

    testWidgets('Password menggunakan mode tersembunyi', (tester) async {
      await tester.pumpWidget(createTestWidget());

      final passwordField = tester.widget<TextField>(
        find.byType(TextField).at(1),
      );

      expect(passwordField.obscureText, isTrue);
    });

    testWidgets('Menampilkan validasi ketika semua input kosong',
        (tester) async {
      await tester.pumpWidget(createTestWidget());

      final loginButton = find.widgetWithText(
        ElevatedButton,
        'Login',
      );

      await tester.ensureVisible(loginButton);
      await tester.tap(loginButton);
      await tester.pump();

      expect(
        find.text('Email dan password wajib diisi.'),
        findsOneWidget,
      );
    });

    testWidgets('Menampilkan validasi ketika password kosong',
        (tester) async {
      await tester.pumpWidget(createTestWidget());

      final emailField = tester.widget<TextField>(
        find.byType(TextField).first,
      );

      emailField.controller!.text = 'test@example.com';

      final loginButton = find.widgetWithText(
        ElevatedButton,
        'Login',
      );

      await tester.ensureVisible(loginButton);
      await tester.tap(loginButton);
      await tester.pump();

      expect(
        find.text('Email dan password wajib diisi.'),
        findsOneWidget,
      );
    });

    testWidgets(
      'Menampilkan validasi ketika email kosong tetapi password terisi',
      (tester) async {
        await tester.pumpWidget(createTestWidget());

        final passwordField = find.byType(TextField).at(1);
        await tester.enterText(passwordField, 'password123');

        final loginButton = find.widgetWithText(
          ElevatedButton,
          'Login',
        );

        await tester.ensureVisible(loginButton);
        await tester.tap(loginButton);
        await tester.pump();

        expect(
          find.text('Email dan password wajib diisi.'),
          findsOneWidget,
        );
      },
    );
  });
}
