
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:robspace_mobile/features/events/domain/event.dart';
import 'package:robspace_mobile/features/events/presentation/widgets/event_state_view.dart';

void main() {
  Widget createTestWidget({
    required bool isLoading,
    required List<Event>? events,
    required Object? error,
    VoidCallback? onRetry,
  }) {
    return MaterialApp(
      home: Scaffold(
        body: EventStateView(
          isLoading: isLoading,
          events: events,
          error: error,
          onRetry: onRetry,
          itemBuilder: (event) => Text(event.name),
        ),
      ),
    );
  }

  testWidgets('menampilkan initial loading state', (tester) async {
    await tester.pumpWidget(createTestWidget(
      isLoading: true,
      events: null,
      error: null,
    ));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('menampilkan data berhasil dimuat', (tester) async {
    const events = [
      Event(
        id: '1',
        name: 'ROBBER',
        location: 'PATS BSD',
        date: '05 October 2026',
        description: 'Nightlife event ROBSPACE.',
      ),
    ];

    await tester.pumpWidget(createTestWidget(
      isLoading: false,
      events: events,
      error: null,
    ));

    expect(find.text('ROBBER'), findsOneWidget);
  });

  testWidgets('menampilkan empty state', (tester) async {
    await tester.pumpWidget(createTestWidget(
      isLoading: false,
      events: const [],
      error: null,
    ));

    expect(find.text('Belum ada event.'), findsOneWidget);
  });

  testWidgets('menampilkan error state dan tombol retry', (tester) async {
    var retryPressed = false;

    await tester.pumpWidget(createTestWidget(
      isLoading: false,
      events: null,
      error: Exception('Gagal memuat data'),
      onRetry: () => retryPressed = true,
    ));

    expect(find.text('Gagal memuat event.'), findsOneWidget);
    expect(find.text('Silakan coba lagi.'), findsOneWidget);
    expect(find.text('Coba Lagi'), findsOneWidget);

    await tester.tap(find.text('Coba Lagi'));
    expect(retryPressed, isTrue);
  });

  testWidgets('tidak menampilkan loading ketika tidak loading', (tester) async {
    await tester.pumpWidget(createTestWidget(
      isLoading: false,
      events: const [],
      error: null,
    ));

    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  testWidgets('menampilkan semua event yang tersedia', (tester) async {
    const events = [
      Event(
        id: '1',
        name: 'ROBBER',
        location: 'BSD',
        date: '05 October 2026',
        description: 'Event 1',
      ),
      Event(
        id: '2',
        name: 'ROBSPACE',
        location: 'Tangerang',
        date: '06 October 2026',
        description: 'Event 2',
      ),
      Event(
        id: '3',
        name: 'NIGHT PARTY',
        location: 'Jakarta',
        date: '07 October 2026',
        description: 'Event 3',
      ),
    ];

    await tester.pumpWidget(createTestWidget(
      isLoading: false,
      events: events,
      error: null,
    ));

    expect(find.text('ROBBER'), findsOneWidget);
    expect(find.text('ROBSPACE'), findsOneWidget);
    expect(find.text('NIGHT PARTY'), findsOneWidget);
  });

  testWidgets('menampilkan widget event dengan nama kosong', (tester) async {
    const events = [
      Event(id: '1', name: '', location: '', date: '', description: ''),
    ];

    await tester.pumpWidget(createTestWidget(
      isLoading: false,
      events: events,
      error: null,
    ));

    expect(find.byType(Text), findsOneWidget);
    expect(find.text(''), findsOneWidget);
  });

  testWidgets('tombol retry dapat ditekan lebih dari sekali', (tester) async {
    var retryCount = 0;

    await tester.pumpWidget(createTestWidget(
      isLoading: false,
      events: null,
      error: Exception('Network error'),
      onRetry: () => retryCount++,
    ));

    await tester.tap(find.text('Coba Lagi'));
    await tester.pump();
    await tester.tap(find.text('Coba Lagi'));

    expect(retryCount, 2);
  });
}
