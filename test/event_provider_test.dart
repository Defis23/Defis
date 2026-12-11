import 'dart:async';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:robspace_mobile/features/events/presentation/providers/event_provider.dart';
import 'package:robspace_mobile/features/events/data/event_repository.dart';
import 'package:robspace_mobile/features/events/domain/event.dart';

void main() {
  final sampleEvents = [
    {
      'id': 'event-1',
      'name': 'ROBSPACE Festival',
      'location': 'Tangerang',
      'date': '2026-12-20',
      'description': 'Music festival',
    },
    {
      'id': 'event-2',
      'name': 'ROBSPACE Party',
      'location': 'BSD',
      'date': '2026-12-25',
      'description': 'Music party',
    },
  ];

  group('EventNotifier Tests', () {
    test('Build berhasil memuat daftar event', () async {
      final repository = EventRepository(
        fetchEvents: () async => sampleEvents,
      );

      final container = ProviderContainer(
        overrides: [
          eventRepositoryProvider.overrideWithValue(repository),
        ],
      );

      final subscription = container.listen(
        eventProvider,
        (previous, next) {},
      );

      addTearDown(() {
        subscription.close();
        container.dispose();
      });

      final events = await container.read(eventProvider.future);

      expect(events.length, 2);
      expect(events.first.name, 'ROBSPACE Festival');
      expect(events.last.name, 'ROBSPACE Party');
    });

    test('Build menghasilkan daftar kosong jika tidak ada event', () async {
      final repository = EventRepository(
        fetchEvents: () async => [],
      );

      final container = ProviderContainer(
        overrides: [
          eventRepositoryProvider.overrideWithValue(repository),
        ],
      );

      final subscription = container.listen(
        eventProvider,
        (previous, next) {},
      );

      addTearDown(() {
        subscription.close();
        container.dispose();
      });

      final events = await container.read(eventProvider.future);

      expect(events, isEmpty);
    });

   test('Build menghasilkan error ketika repository gagal', () async {
  final repository = EventRepository(
    fetchEvents: () async {
      throw Exception('Gagal mengambil event');
    },
  );

  final container = ProviderContainer(
    overrides: [
      eventRepositoryProvider.overrideWithValue(repository),
    ],
  );

  final errorDetected = Completer<void>();

  final subscription = container.listen(
    eventProvider,
    (previous, next) {
      if (next.hasError && !errorDetected.isCompleted) {
        errorDetected.complete();
      }
    },
  );

  addTearDown(() {
    subscription.close();
    container.dispose();
  });

  await errorDetected.future.timeout(
    const Duration(seconds: 5),
  );

  final state = container.read(eventProvider);

  expect(state.hasError, isTrue);
  expect(state.error, isA<Exception>());
});

    test('Retry berhasil mengambil ulang daftar event', () async {
      var callCount = 0;

      final repository = EventRepository(
        fetchEvents: () async {
          callCount++;
          return sampleEvents;
        },
      );

      final container = ProviderContainer(
        overrides: [
          eventRepositoryProvider.overrideWithValue(repository),
        ],
      );

      final subscription = container.listen(
        eventProvider,
        (previous, next) {},
      );

      addTearDown(() {
        subscription.close();
        container.dispose();
      });

      await container.read(eventProvider.future);

      final notifier = container.read(eventProvider.notifier);
      await notifier.retry();

      final state = container.read(eventProvider);

      expect(callCount, 2);
      expect(state.hasValue, isTrue);
      expect(state.value!.length, 2);
    });

    test('Retry memperbarui data event terbaru', () async {
      var callCount = 0;

      final repository = EventRepository(
        fetchEvents: () async {
          callCount++;

          if (callCount == 1) {
            return [sampleEvents.first];
          }

          return sampleEvents;
        },
      );

      final container = ProviderContainer(
        overrides: [
          eventRepositoryProvider.overrideWithValue(repository),
        ],
      );

      final subscription = container.listen(
        eventProvider,
        (previous, next) {},
      );

      addTearDown(() {
        subscription.close();
        container.dispose();
      });

      final firstEvents = await container.read(eventProvider.future);

      expect(firstEvents.length, 1);

      await container.read(eventProvider.notifier).retry();

      final state = container.read(eventProvider);

      expect(state.value!.length, 2);
      expect(state.value!.last.name, 'ROBSPACE Party');
    });

    test('Retry menyimpan error jika pengambilan ulang gagal', () async {
      var callCount = 0;

      final repository = EventRepository(
        fetchEvents: () async {
          callCount++;

          if (callCount == 1) {
            return sampleEvents;
          }

          throw Exception('Retry gagal');
        },
      );

      final container = ProviderContainer(
        overrides: [
          eventRepositoryProvider.overrideWithValue(repository),
        ],
      );

      final subscription = container.listen(
        eventProvider,
        (previous, next) {},
      );

      addTearDown(() {
        subscription.close();
        container.dispose();
      });

      await container.read(eventProvider.future);

      await container.read(eventProvider.notifier).retry();

      final state = container.read(eventProvider);

      expect(state.hasError, isTrue);
      expect(state.error, isA<Exception>());
    });
  });

  group('Event Data Tests', () {
    test('Event memiliki data sesuai JSON', () {
      final event = Event.fromJson(sampleEvents.first);

      expect(event.id, 'event-1');
      expect(event.name, 'ROBSPACE Festival');
      expect(event.location, 'Tangerang');
      expect(event.date, '2026-12-20');
      expect(event.description, 'Music festival');
    });
  });
}
