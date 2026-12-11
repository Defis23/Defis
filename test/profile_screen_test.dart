
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:robspace_mobile/features/profile/data/profile_repository.dart';
import 'package:robspace_mobile/routes/app_routes.dart';
import 'package:robspace_mobile/screens/profile_screen.dart';

class FakeProfileRepository extends ProfileRepository {
  FakeProfileRepository({this.onLogout});

  final Future<void> Function()? onLogout;
  int logoutCalls = 0;

  @override
  Future<void> logout() async {
    logoutCalls++;

    if (onLogout != null) {
      await onLogout!();
    }
  }
}

void main() {
  Widget createTestWidget(FakeProfileRepository repository) {
    return MaterialApp(
      initialRoute: '/profile-test',
      routes: {
        '/profile-test': (_) => ProfileScreen(
              profileRepository: repository,
            ),
        AppRoutes.login: (_) => const Scaffold(
              body: Text('Login Test Page'),
            ),
      },
    );
  }

  group('ProfileScreen Widget Tests', () {
    testWidgets('Menampilkan judul MY PROFILE', (tester) async {
      await tester.pumpWidget(
        createTestWidget(FakeProfileRepository()),
      );

      expect(find.text('MY PROFILE'), findsOneWidget);
    });

    testWidgets('Menampilkan nama pengguna Defis', (tester) async {
      await tester.pumpWidget(
        createTestWidget(FakeProfileRepository()),
      );

      expect(find.text('Defis'), findsWidgets);
    });

    testWidgets('Menampilkan email pengguna', (tester) async {
      await tester.pumpWidget(
        createTestWidget(FakeProfileRepository()),
      );

      expect(find.text('admin@robspace.com'), findsOneWidget);
    });

    testWidgets('Menampilkan label ROBSPACE MEMBER', (tester) async {
      await tester.pumpWidget(
        createTestWidget(FakeProfileRepository()),
      );

      expect(find.text('ROBSPACE MEMBER'), findsOneWidget);
    });

    testWidgets('Menampilkan informasi akun', (tester) async {
      await tester.pumpWidget(
        createTestWidget(FakeProfileRepository()),
      );

      expect(find.text('ACCOUNT INFORMATION'), findsOneWidget);
      expect(find.text('Full Name'), findsOneWidget);
      expect(find.text('Email Address'), findsOneWidget);
    });

    testWidgets('Menampilkan bagian Account Settings', (tester) async {
      await tester.pumpWidget(
        createTestWidget(FakeProfileRepository()),
      );

      expect(find.text('Account Settings'), findsOneWidget);
      expect(
        find.text('Keluar dari akun ROBSPACE kamu dengan aman.'),
        findsOneWidget,
      );
    });

    testWidgets('Menampilkan footer ROBSPACE', (tester) async {
      await tester.pumpWidget(
        createTestWidget(FakeProfileRepository()),
      );

      await tester.scrollUntilVisible(
        find.text('Discover. Connect. Experience.'),
        300,
      );

      expect(
        find.text('Discover. Connect. Experience.'),
        findsOneWidget,
      );
    });

    testWidgets('Logout berhasil membuka halaman login', (tester) async {
      final repository = FakeProfileRepository();

      await tester.pumpWidget(
        createTestWidget(repository),
      );

      final logoutButton = find.text('Logout');

      await tester.ensureVisible(logoutButton);
      await tester.tap(logoutButton);
      await tester.pumpAndSettle();

      expect(repository.logoutCalls, 1);
      expect(find.text('Login Test Page'), findsOneWidget);
    });

    testWidgets('Menampilkan pesan ketika logout gagal', (tester) async {
      final repository = FakeProfileRepository(
        onLogout: () async {
          throw Exception('Logout error');
        },
      );

      await tester.pumpWidget(
        createTestWidget(repository),
      );

      final logoutButton = find.text('Logout');

      await tester.ensureVisible(logoutButton);
      await tester.tap(logoutButton);
      await tester.pumpAndSettle();

      expect(
        find.text('Logout gagal. Silakan coba lagi.'),
        findsOneWidget,
      );

      expect(find.text('Logout'), findsOneWidget);
    });

    testWidgets('Menampilkan loading selama proses logout', (tester) async {
      final completer = Completer<void>();

      final repository = FakeProfileRepository(
        onLogout: () => completer.future,
      );

      await tester.pumpWidget(
        createTestWidget(repository),
      );

      final logoutButton = find.text('Logout');

      await tester.ensureVisible(logoutButton);
      await tester.tap(logoutButton);
      await tester.pump();

      expect(
        find.byType(CircularProgressIndicator),
        findsOneWidget,
      );

      expect(repository.logoutCalls, 1);

      completer.complete();

      await tester.pumpAndSettle();

      expect(find.text('Login Test Page'), findsOneWidget);
    });
  });
}
