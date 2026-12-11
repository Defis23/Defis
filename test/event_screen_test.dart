import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:robspace_mobile/features/events/data/event_repository.dart';
import 'package:robspace_mobile/features/events/domain/event.dart';
import 'package:robspace_mobile/features/events/presentation/providers/event_provider.dart';
import 'package:robspace_mobile/features/events/presentation/screens/event_screen.dart';

void main() {
  final testEvent = Event(
    id: 'event-001',
    name: 'ROBSPACE NIGHT',
    location: 'PATS BSD',
    date: '26-12-2026',
    description: 'Night party experience',
  );

  Future<void> pumpEventScreen(
    WidgetTester tester, {
    List<Event>? events,
  }) async {
    final repository = EventRepository(
      fetchEvents: () async => (events ?? [testEvent])
          .map(
            (event) => <String, dynamic>{
              'id': event.id,
              'name': event.name,
              'location': event.location,
              'date': event.date,
              'description': event.description,
            },
          )
          .toList(),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [eventRepositoryProvider.overrideWithValue(repository)],
        child: const MaterialApp(home: EventScreen()),
      ),
    );

    await tester.pumpAndSettle();
  }

  // Menggulir layar sampai tombol daftar terlihat.
  Future<void> openRegistrationForm(WidgetTester tester) async {
    final button = find.text('Daftar Event Sekarang');

    await tester.ensureVisible(button);
    await tester.pumpAndSettle();

    await tester.tap(button);
    await tester.pumpAndSettle();
  }

  // Menggulir formulir sampai tombol submit terlihat.
  Future<void> tapSubmitButton(WidgetTester tester) async {
    final button = find.text('Submit Pendaftaran');

    await tester.ensureVisible(button);
    await tester.pumpAndSettle();

    await tester.tap(button);
    await tester.pumpAndSettle();
  }

  // Mengisi kolom formulir.
  Future<void> enterFormField(
    WidgetTester tester,
    String label,
    String value,
  ) async {
    final field = find.widgetWithText(TextFormField, label);

    await tester.ensureVisible(field);
    await tester.pumpAndSettle();

    await tester.enterText(field, value);
    await tester.pumpAndSettle();
  }

  group('EventScreen Widget Tests', () {
    testWidgets('Menampilkan judul halaman event', (tester) async {
      await pumpEventScreen(tester);

      expect(find.text('ROBSPACE EVENTS'), findsOneWidget);
    });

    testWidgets('Menampilkan nama event', (tester) async {
      await pumpEventScreen(tester);

      expect(find.text('ROBSPACE NIGHT'), findsOneWidget);
    });

    testWidgets('Menampilkan lokasi event', (tester) async {
      await pumpEventScreen(tester);

      expect(find.text('PATS BSD'), findsOneWidget);
    });

    testWidgets('Menampilkan tanggal event', (tester) async {
      await pumpEventScreen(tester);

      expect(find.text('26-12-2026'), findsOneWidget);
    });

    testWidgets('Menampilkan deskripsi event', (tester) async {
      await pumpEventScreen(tester);

      expect(find.text('Night party experience'), findsOneWidget);
    });

    testWidgets('Menampilkan label featured event', (tester) async {
      await pumpEventScreen(tester);

      expect(find.text('FEATURED EVENT'), findsOneWidget);
    });

    testWidgets('Menampilkan tombol daftar event', (tester) async {
      await pumpEventScreen(tester);

      expect(find.text('Daftar Event Sekarang'), findsOneWidget);
    });

    testWidgets('Membuka formulir ketika tombol daftar ditekan', (
      tester,
    ) async {
      await pumpEventScreen(tester);

      await openRegistrationForm(tester);

      expect(find.text('Join the experience.'), findsOneWidget);
      expect(find.text('Submit Pendaftaran'), findsOneWidget);
    });

    testWidgets('Formulir menampilkan nama event yang dipilih', (tester) async {
      await pumpEventScreen(tester);

      await openRegistrationForm(tester);

      expect(find.text('ROBSPACE NIGHT'), findsNWidgets(2));
    });

    testWidgets('Formulir menampilkan kolom nama lengkap', (tester) async {
      await pumpEventScreen(tester);

      await openRegistrationForm(tester);

      expect(find.text('Nama Lengkap'), findsOneWidget);
    });

    testWidgets('Formulir menampilkan kolom email', (tester) async {
      await pumpEventScreen(tester);

      await openRegistrationForm(tester);

      expect(find.text('Email'), findsOneWidget);
    });

    testWidgets('Nama kosong menampilkan pesan validasi', (tester) async {
      await pumpEventScreen(tester);

      await openRegistrationForm(tester);
      await tapSubmitButton(tester);

      expect(find.text('Nama wajib diisi.'), findsOneWidget);
    });

    testWidgets('Email kosong menampilkan pesan validasi', (tester) async {
      await pumpEventScreen(tester);

      await openRegistrationForm(tester);

      await enterFormField(tester, 'Nama Lengkap', 'Defis');
      await tapSubmitButton(tester);

      expect(find.text('Email wajib diisi.'), findsOneWidget);
    });

    testWidgets('Nama terlalu pendek menampilkan pesan validasi', (
      tester,
    ) async {
      await pumpEventScreen(tester);

      await openRegistrationForm(tester);

      await enterFormField(tester, 'Nama Lengkap', 'D');
      await tapSubmitButton(tester);

      expect(find.text('Nama minimal 2 karakter.'), findsOneWidget);
    });

    testWidgets('Email tidak valid menampilkan pesan validasi', (tester) async {
      await pumpEventScreen(tester);

      await openRegistrationForm(tester);

      await enterFormField(tester, 'Nama Lengkap', 'Defis');
      await enterFormField(tester, 'Email', 'email-salah');

      await tapSubmitButton(tester);

      expect(find.text('Format email tidak valid.'), findsOneWidget);
    });

    testWidgets('Menampilkan beberapa event sekaligus', (tester) async {
      final secondEvent = Event(
        id: 'event-002',
        name: 'ROBSPACE FEST',
        location: 'TANGERANG',
        date: '27-12-2026',
        description: 'Music festival',
      );

      await pumpEventScreen(tester, events: [testEvent, secondEvent]);

      expect(find.text('ROBSPACE NIGHT'), findsOneWidget);
      expect(find.text('ROBSPACE FEST'), findsOneWidget);
    });
  });
}
