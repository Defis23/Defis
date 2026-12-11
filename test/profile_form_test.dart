
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:robspace_mobile/features/profile/presentation/widgets/profile_form.dart';
import 'package:robspace_mobile/models/user_model.dart';

void main() {
  const testName = 'Defis';
  const testEmail = 'defis@example.com';

  Widget createTestWidget({
    bool isLoading = false,
    String? errorMessage,
    VoidCallback? onLogout,
  }) {
    return MaterialApp(
      home: Scaffold(
        body: ProfileForm(
          user: UserModel(
            name: testName,
            email: testEmail,
          ),
          isLoading: isLoading,
          errorMessage: errorMessage,
          onLogout: onLogout ?? () {},
        ),
      ),
    );
  }

  group('ProfileForm Widget Tests', () {
    testWidgets('Menampilkan nama pengguna', (tester) async {
      await tester.pumpWidget(createTestWidget());

      expect(find.text(testName), findsOneWidget);
    });

    testWidgets('Menampilkan email pengguna', (tester) async {
      await tester.pumpWidget(createTestWidget());

      expect(find.text(testEmail), findsOneWidget);
    });

    testWidgets('Menampilkan foto profil pengguna', (tester) async {
      await tester.pumpWidget(createTestWidget());

      expect(find.byType(CircleAvatar), findsOneWidget);
      expect(find.byIcon(Icons.person), findsOneWidget);
    });

    testWidgets('Menampilkan tombol Logout', (tester) async {
      await tester.pumpWidget(createTestWidget());

      expect(find.text('Logout'), findsOneWidget);
      expect(find.byType(OutlinedButton), findsOneWidget);
    });

    testWidgets('Tombol Logout menjalankan callback', (tester) async {
      var logoutCalled = false;

      await tester.pumpWidget(
        createTestWidget(
          onLogout: () {
            logoutCalled = true;
          },
        ),
      );

      await tester.tap(find.text('Logout'));

      expect(logoutCalled, isTrue);
    });

    testWidgets('Menampilkan pesan error ketika tersedia', (tester) async {
      await tester.pumpWidget(
        createTestWidget(
          errorMessage: 'Gagal logout',
        ),
      );

      expect(find.text('Gagal logout'), findsOneWidget);
    });

    testWidgets('Tidak menampilkan pesan error jika null', (tester) async {
      await tester.pumpWidget(
        createTestWidget(
          errorMessage: null,
        ),
      );

      expect(find.text('Gagal logout'), findsNothing);
    });

    testWidgets('Menampilkan indikator loading saat logout', (tester) async {
      await tester.pumpWidget(
        createTestWidget(
          isLoading: true,
        ),
      );

      expect(find.text('Sedang logout...'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('Tombol Logout dinonaktifkan saat loading', (tester) async {
      await tester.pumpWidget(
        createTestWidget(
          isLoading: true,
        ),
      );

      final button = tester.widget<OutlinedButton>(
        find.byType(OutlinedButton),
      );

      expect(button.onPressed, isNull);
    });
  });
}
