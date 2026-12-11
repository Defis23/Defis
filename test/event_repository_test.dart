
import 'package:flutter_test/flutter_test.dart';
import 'package:robspace_mobile/features/events/data/event_repository.dart';

void main() {
  late List<Map<String, dynamic>> testData;
  late EventRepository repository;

  setUp(() {
    testData = [];

    repository = EventRepository(
      fetchEvents: () async => testData,
    );
  });

  group('EventRepository tests', () {
    test('Berhasil mengambil daftar event kosong', () async {
      final events = await repository.getEvents();

      expect(events, isEmpty);
    });

    test('Berhasil mengambil satu event', () async {
      testData = [
        {
          'id': 'event-001',
          'name': 'ROBSPACE',
          'location': 'PATS BSD',
          'date': '26-11-2026',
          'description': 'Night party experience',
        },
      ];

      final events = await repository.getEvents();

      expect(events, hasLength(1));
      expect(events.first.id, 'event-001');
      expect(events.first.name, 'ROBSPACE');
      expect(events.first.location, 'PATS BSD');
      expect(events.first.date, '26-11-2026');
      expect(events.first.description, 'Night party experience');
    });

    test('Berhasil mengambil beberapa event', () async {
      testData = [
        {
          'id': 'event-001',
          'name': 'ROBSPACE NIGHT',
          'location': 'BSD',
          'date': '26-11-2026',
          'description': 'Night party',
        },
        {
          'id': 'event-002',
          'name': 'ROBSPACE FEST',
          'location': 'TANGERANG',
          'date': '27-11-2026',
          'description': 'Music festival',
        },
      ];

      final events = await repository.getEvents();

      expect(events, hasLength(2));
      expect(events[0].id, 'event-001');
      expect(events[0].name, 'ROBSPACE NIGHT');
      expect(events[1].id, 'event-002');
      expect(events[1].name, 'ROBSPACE FEST');
    });

    test('Data nama event kosong menghasilkan FormatException', () async {
      testData = [
        {'id': 'event-001', 'name': ''},
      ];

      expect(
        () => repository.getEvents(),
        throwsA(isA<FormatException>()),
      );
    });

    test('Lokasi dan deskripsi opsional boleh kosong', () async {
      testData = [
        {
          'id': 'event-001',
          'name': 'ROBSPACE',
        },
      ];

      final events = await repository.getEvents();

      expect(events.first.location, '');
      expect(events.first.date, '');
      expect(events.first.description, '');
    });

    test('Error dari sumber data diteruskan', () async {
      repository = EventRepository(
        fetchEvents: () async {
          throw Exception('Firestore tidak tersedia');
        },
      );

      expect(
        () => repository.getEvents(),
        throwsException,
      );
    });
  });
}
