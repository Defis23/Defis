import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:robspace_mobile/routes/app_routes.dart';
import 'package:robspace_mobile/screens/dashboard_screen.dart';

void main() {
  Widget createTestWidget() {
    return MaterialApp(
      home: const DashboardScreen(),
      routes: {
        AppRoutes.events: (_) => const Scaffold(
              body: Text('Events Test Page'),
            ),
        AppRoutes.profile: (_) => const Scaffold(
              body: Text('Profile Test Page'),
            ),
      },
    );
  }

  group('DashboardScreen Widget Tests', () {
    testWidgets('Menampilkan dashboard ROBSPACE', (tester) async {
      await tester.pumpWidget(createTestWidget());

      expect(find.text('ROBSPACE'), findsWidgets);
      expect(find.text('Welcome to\nROBSPACE.'), findsOneWidget);
    });

    testWidgets('Menampilkan bagian welcome', (tester) async {
      await tester.pumpWidget(createTestWidget());

      expect(find.text('YOUR EVENT EXPERIENCE'), findsOneWidget);
      expect(
        find.text(
          'Temukan event, nikmati pengalaman, dan jadilah bagian dari momen istimewa.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('Menampilkan featured card', (tester) async {
      await tester.pumpWidget(createTestWidget());

      expect(find.text('EXPLORE SOMETHING NEW'), findsOneWidget);
      expect(
        find.text('Your next\nfavorite event\nstarts here.'),
        findsOneWidget,
      );
      expect(
        find.text('Discover events and create unforgettable memories.'),
        findsOneWidget,
      );
    });

    testWidgets('Menampilkan tombol Explore Events', (tester) async {
      await tester.pumpWidget(createTestWidget());

      expect(find.text('Explore Events'), findsOneWidget);
    });

    testWidgets('Menampilkan bagian Quick Access', (tester) async {
      await tester.pumpWidget(createTestWidget());

      expect(find.text('Quick Access'), findsOneWidget);
      expect(
        find.text('Akses fitur ROBSPACE dengan mudah.'),
        findsOneWidget,
      );
    });

    testWidgets('Menampilkan kartu Event', (tester) async {
      await tester.pumpWidget(createTestWidget());

      expect(find.text('Event'), findsOneWidget);
      expect(
        find.text('Jelajahi event yang tersedia.'),
        findsOneWidget,
      );
    });

    testWidgets('Menampilkan kartu Profile', (tester) async {
      await tester.pumpWidget(createTestWidget());

      expect(find.text('Profile'), findsOneWidget);
      expect(
        find.text('Kelola informasi profil kamu.'),
        findsOneWidget,
      );
    });

    testWidgets('Menampilkan footer ROBSPACE', (tester) async {
      await tester.pumpWidget(createTestWidget());

      await tester.scrollUntilVisible(
        find.text('Create memories. Experience more.'),
        300,
      );

      expect(
        find.text('Create memories. Experience more.'),
        findsOneWidget,
      );
    });

    testWidgets('Tombol profil membuka halaman profil', (tester) async {
      await tester.pumpWidget(createTestWidget());

      await tester.tap(find.byTooltip('Buka profil'));
      await tester.pumpAndSettle();

      expect(find.text('Profile Test Page'), findsOneWidget);
    });

    testWidgets('Tombol Explore Events membuka halaman event',
        (tester) async {
      await tester.pumpWidget(createTestWidget());

      final exploreButton = find.text('Explore Events');
      await tester.ensureVisible(exploreButton);
      await tester.tap(exploreButton);
      await tester.pumpAndSettle();

      expect(find.text('Events Test Page'), findsOneWidget);
    });
  });
}
