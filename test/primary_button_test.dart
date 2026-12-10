
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:robspace_mobile/widgets/primary_button.dart';

void main() {
  group('PrimaryButton Tests', () {
    testWidgets('Menampilkan teks tombol', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PrimaryButton(
              text: 'Login',
              onPressed: () {},
            ),
          ),
        ),
      );

      expect(find.text('Login'), findsOneWidget);
    });

    testWidgets('Menampilkan ElevatedButton', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PrimaryButton(
              text: 'Daftar',
              onPressed: () {},
            ),
          ),
        ),
      );

      expect(find.byType(ElevatedButton), findsOneWidget);
    });

    testWidgets('Callback dijalankan ketika tombol ditekan',
        (tester) async {
      var pressed = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PrimaryButton(
              text: 'Login',
              onPressed: () {
                pressed = true;
              },
            ),
          ),
        ),
      );

      await tester.tap(find.byType(ElevatedButton));

      expect(pressed, isTrue);
    });

    testWidgets('Callback hanya dijalankan sekali untuk satu tekanan',
        (tester) async {
      var count = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PrimaryButton(
              text: 'Submit',
              onPressed: () {
                count++;
              },
            ),
          ),
        ),
      );

      await tester.tap(find.byType(ElevatedButton));

      expect(count, 1);
    });

    testWidgets('Callback dapat dijalankan beberapa kali',
        (tester) async {
      var count = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PrimaryButton(
              text: 'Tambah',
              onPressed: () {
                count++;
              },
            ),
          ),
        ),
      );

      await tester.tap(find.byType(ElevatedButton));
      await tester.tap(find.byType(ElevatedButton));

      expect(count, 2);
    });

    testWidgets('Tinggi tombol adalah 50 piksel', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PrimaryButton(
              text: 'Login',
              onPressed: () {},
            ),
          ),
        ),
      );

      final size = tester.getSize(find.byType(SizedBox));

      expect(size.height, 50);
    });

    testWidgets('Lebar tombol mengikuti lebar area tersedia',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 320,
              child: PrimaryButton(
                text: 'Login',
                onPressed: () {},
              ),
            ),
          ),
        ),
      );

      final size = tester.getSize(find.byType(SizedBox).last);

      expect(size.width, 320);
    });

    testWidgets('Tombol tetap tampil setelah ditekan',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PrimaryButton(
              text: 'Konfirmasi',
              onPressed: () {},
            ),
          ),
        ),
      );

      await tester.tap(find.byType(ElevatedButton));
      await tester.pump();

      expect(find.text('Konfirmasi'), findsOneWidget);
    });

    testWidgets('Teks tombol berubah ketika widget dibangun ulang',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PrimaryButton(
              text: 'Login',
              onPressed: () {},
            ),
          ),
        ),
      );

      expect(find.text('Login'), findsOneWidget);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PrimaryButton(
              text: 'Berhasil',
              onPressed: () {},
            ),
          ),
        ),
      );

      expect(find.text('Login'), findsNothing);
      expect(find.text('Berhasil'), findsOneWidget);
    });

    testWidgets('Callback terbaru digunakan setelah widget dibangun ulang',
        (tester) async {
      var oldCallbackCount = 0;
      var newCallbackCount = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PrimaryButton(
              text: 'Submit',
              onPressed: () {
                oldCallbackCount++;
              },
            ),
          ),
        ),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PrimaryButton(
              text: 'Submit',
              onPressed: () {
                newCallbackCount++;
              },
            ),
          ),
        ),
      );

      await tester.tap(find.byType(ElevatedButton));

      expect(oldCallbackCount, 0);
      expect(newCallbackCount, 1);
    });
  });
}
