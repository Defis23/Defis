
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:robspace_mobile/widgets/app_text_field.dart';

void main() {
  group('AppTextField Tests', () {
    testWidgets('Menampilkan label dengan benar', (tester) async {
      final controller = TextEditingController();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppTextField(
              label: 'Nama Lengkap',
              controller: controller,
            ),
          ),
        ),
      );

      expect(find.text('Nama Lengkap'), findsOneWidget);

      controller.dispose();
    });

    testWidgets('Menampilkan widget TextField', (tester) async {
      final controller = TextEditingController();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppTextField(
              label: 'Email',
              controller: controller,
            ),
          ),
        ),
      );

      expect(find.byType(TextField), findsOneWidget);

      controller.dispose();
    });

    testWidgets('Input dapat menerima teks', (tester) async {
      final controller = TextEditingController();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppTextField(
              label: 'Nama',
              controller: controller,
            ),
          ),
        ),
      );

      await tester.enterText(find.byType(TextField), 'Defis');

      expect(controller.text, 'Defis');

      controller.dispose();
    });

    testWidgets('Input kosong secara default', (tester) async {
      final controller = TextEditingController();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppTextField(
              label: 'Nama',
              controller: controller,
            ),
          ),
        ),
      );

      expect(controller.text, isEmpty);

      controller.dispose();
    });

    testWidgets('ObscureText default bernilai false', (tester) async {
      final controller = TextEditingController();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppTextField(
              label: 'Email',
              controller: controller,
            ),
          ),
        ),
      );

      final field = tester.widget<TextField>(
        find.byType(TextField),
      );

      expect(field.obscureText, isFalse);

      controller.dispose();
    });

    testWidgets('ObscureText dapat diaktifkan', (tester) async {
      final controller = TextEditingController();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppTextField(
              label: 'Password',
              controller: controller,
              obscureText: true,
            ),
          ),
        ),
      );

      final field = tester.widget<TextField>(
        find.byType(TextField),
      );

      expect(field.obscureText, isTrue);

      controller.dispose();
    });

    testWidgets('Menggunakan OutlineInputBorder', (tester) async {
      final controller = TextEditingController();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppTextField(
              label: 'Email',
              controller: controller,
            ),
          ),
        ),
      );

      final field = tester.widget<TextField>(
        find.byType(TextField),
      );

      expect(
        field.decoration?.border,
        isA<OutlineInputBorder>(),
      );

      controller.dispose();
    });

    testWidgets('Controller tetap sinkron setelah input berubah',
        (tester) async {
      final controller = TextEditingController();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppTextField(
              label: 'Nama',
              controller: controller,
            ),
          ),
        ),
      );

      await tester.enterText(find.byType(TextField), 'Charles');
      expect(controller.text, 'Charles');

      await tester.enterText(find.byType(TextField), 'Defis');
      expect(controller.text, 'Defis');

      controller.dispose();
    });

    // TEST TAMBAHAN 1
    testWidgets('Label sesuai dengan properti label yang diberikan',
        (tester) async {
      final controller = TextEditingController();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppTextField(
              label: 'Alamat Email',
              controller: controller,
            ),
          ),
        ),
      );

      final field = tester.widget<TextField>(
        find.byType(TextField),
      );

      expect(field.decoration?.labelText, 'Alamat Email');

      controller.dispose();
    });

    // TEST TAMBAHAN 2
    testWidgets('Password tetap menggunakan obscureText ketika aktif',
        (tester) async {
      final controller = TextEditingController();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppTextField(
              label: 'Password',
              controller: controller,
              obscureText: true,
            ),
          ),
        ),
      );

      await tester.enterText(
        find.byType(TextField),
        'password123',
      );

      final field = tester.widget<TextField>(
        find.byType(TextField),
      );

      expect(field.obscureText, isTrue);
      expect(controller.text, 'password123');

      controller.dispose();
    });

    // TEST TAMBAHAN 3
    testWidgets('Input dapat menerima karakter khusus', (tester) async {
      final controller = TextEditingController();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppTextField(
              label: 'Email',
              controller: controller,
            ),
          ),
        ),
      );

      await tester.enterText(
        find.byType(TextField),
        'defis+test@example.com',
      );

      expect(
        controller.text,
        'defis+test@example.com',
      );

      controller.dispose();
    });
  });
}
