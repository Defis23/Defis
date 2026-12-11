
import 'package:flutter_test/flutter_test.dart';
import 'package:robspace_mobile/features/events/domain/event.dart';

void main() {
  group('Event model tests', () {
    test('Model valid berhasil dibuat dari JSON', () {
      final event = Event.fromJson({
        'id': 1,
        'name': 'ROBBER',
        'location': 'PATS BSD',
        'date': '05 October 2026',
        'description': 'Nightlife event ROBSPACE.',
      });

      expect(event.id, '1');
      expect(event.name, 'ROBBER');
      expect(event.location, 'PATS BSD');
      expect(event.date, '05 October 2026');
      expect(event.description, 'Nightlife event ROBSPACE.');
    });

    test('ID angka dikonversi menjadi String', () {
      final event = Event.fromJson({'id': 123, 'name': 'ROBSPACE'});
      expect(event.id, '123');
    });

    test('ID String diterima', () {
      final event = Event.fromJson({'id': 'event-001', 'name': 'ROBSPACE'});
      expect(event.id, 'event-001');
    });

    test('ID kosong menghasilkan FormatException', () {
      expect(
        () => Event.fromJson({'id': '', 'name': 'ROBSPACE'}),
        throwsA(isA<FormatException>()),
      );
    });

    test('ID null menghasilkan FormatException', () {
      expect(
        () => Event.fromJson({'id': null, 'name': 'ROBSPACE'}),
        throwsA(isA<FormatException>()),
      );
    });

    test('ID tidak tersedia menghasilkan FormatException', () {
      expect(
        () => Event.fromJson({'name': 'ROBSPACE'}),
        throwsA(isA<FormatException>()),
      );
    });

    test('Nama kosong menghasilkan FormatException', () {
      expect(
        () => Event.fromJson({'id': '1', 'name': ''}),
        throwsA(isA<FormatException>()),
      );
    });

    test('Nama hanya spasi menghasilkan FormatException', () {
      expect(
        () => Event.fromJson({'id': '1', 'name': '   '}),
        throwsA(isA<FormatException>()),
      );
    });

    test('Nama null menghasilkan FormatException', () {
      expect(
        () => Event.fromJson({'id': '1', 'name': null}),
        throwsA(isA<FormatException>()),
      );
    });

    test('Nama dengan spasi di awal dan akhir dipangkas', () {
      final event = Event.fromJson({'id': '1', 'name': '  ROBSPACE  '});
      expect(event.name, 'ROBSPACE');
    });

    test('Field opsional yang tidak tersedia menjadi String kosong', () {
      final event = Event.fromJson({'id': '1', 'name': 'ROBSPACE'});
      expect(event.location, '');
      expect(event.date, '');
      expect(event.description, '');
    });

    test('Field angka dikonversi menjadi String', () {
      final event = Event.fromJson({
        'id': 1,
        'name': 'ROBSPACE',
        'location': 123,
        'date': 2026,
        'description': 456,
      });

      expect(event.location, '123');
      expect(event.date, '2026');
      expect(event.description, '456');
    });

    test('Field null menjadi String kosong', () {
      final event = Event.fromJson({
        'id': '1',
        'name': 'ROBSPACE',
        'location': null,
        'date': null,
        'description': null,
      });

      expect(event.location, '');
      expect(event.date, '');
      expect(event.description, '');
    });

    test('FormatException memiliki pesan yang benar', () {
      expect(
        () => Event.fromJson({'id': '', 'name': ''}),
        throwsA(
          isA<FormatException>().having(
            (error) => error.message,
            'message',
            'ID atau nama event tidak valid.',
          ),
        ),
      );
    });

    // Pengujian tambahan

    test('Nama event berupa angka dikonversi menjadi String', () {
      final event = Event.fromJson({'id': '1', 'name': 123});
      expect(event.name, '123');
    });

    test('Nama event berupa boolean dikonversi menjadi String', () {
      final event = Event.fromJson({'id': '1', 'name': true});
      expect(event.name, 'true');
    });

    test('Lokasi berupa boolean dikonversi menjadi String', () {
      final event = Event.fromJson({
        'id': '1',
        'name': 'ROBSPACE',
        'location': true,
      });
      expect(event.location, 'true');
    });

    test('Tanggal berupa boolean dikonversi menjadi String', () {
      final event = Event.fromJson({
        'id': '1',
        'name': 'ROBSPACE',
        'date': false,
      });
      expect(event.date, 'false');
    });

    test('Deskripsi berupa boolean dikonversi menjadi String', () {
      final event = Event.fromJson({
        'id': '1',
        'name': 'ROBSPACE',
        'description': true,
      });
      expect(event.description, 'true');
    });

    test('ID angka desimal dikonversi menjadi String', () {
      final event = Event.fromJson({'id': 12.5, 'name': 'ROBSPACE'});
      expect(event.id, '12.5');
    });

    test('Nama dengan karakter Unicode diterima', () {
      final event = Event.fromJson({'id': '1', 'name': 'ROBSPACE 東京'});
      expect(event.name, 'ROBSPACE 東京');
    });

    test('Lokasi dengan karakter Unicode diterima', () {
      final event = Event.fromJson({
        'id': '1',
        'name': 'ROBSPACE',
        'location': 'Tangerang Selatan',
      });
      expect(event.location, 'Tangerang Selatan');
    });

    test('Deskripsi kosong tetap diterima', () {
      final event = Event.fromJson({
        'id': '1',
        'name': 'ROBSPACE',
        'description': '',
      });
      expect(event.description, '');
    });

    test('Tanggal kosong tetap diterima', () {
      final event = Event.fromJson({
        'id': '1',
        'name': 'ROBSPACE',
        'date': '',
      });
      expect(event.date, '');
    });

    test('Nama dengan satu spasi di tengah tetap dipertahankan', () {
      final event = Event.fromJson({
        'id': '1',
        'name': 'ROB SPACE',
      });
      expect(event.name, 'ROB SPACE');
    });

    test('ID dengan format UUID diterima', () {
      final event = Event.fromJson({
        'id': 'event-123-abc',
        'name': 'ROBSPACE',
      });
      expect(event.id, 'event-123-abc');
    });

    test('Lokasi berupa angka desimal dikonversi menjadi String', () {
      final event = Event.fromJson({
        'id': '1',
        'name': 'ROBSPACE',
        'location': 10.5,
      });
      expect(event.location, '10.5');
    });

    test('Tanggal berupa angka dikonversi menjadi String', () {
      final event = Event.fromJson({
        'id': '1',
        'name': 'ROBSPACE',
        'date': 20261210,
      });
      expect(event.date, '20261210');
    });

    test('Deskripsi berupa angka dikonversi menjadi String', () {
      final event = Event.fromJson({
        'id': '1',
        'name': 'ROBSPACE',
        'description': 2026,
      });
      expect(event.description, '2026');
    });

    // 3 pengujian tambahan

    test('ID yang hanya berisi spasi tetap dipertahankan', () {
      final event = Event.fromJson({
        'id': '   ',
        'name': 'ROBSPACE',
      });

      expect(event.id, '   ');
    });

    test('Nama dengan tab dan newline saja menghasilkan FormatException', () {
      expect(
        () => Event.fromJson({
          'id': '1',
          'name': '\t\n ',
        }),
        throwsA(isA<FormatException>()),
      );
    });

    test('Field opsional yang berisi spasi tetap dipertahankan', () {
      final event = Event.fromJson({
        'id': '1',
        'name': 'ROBSPACE',
        'location': '   ',
        'date': '\t',
        'description': '  ',
      });

      expect(event.location, '   ');
      expect(event.date, '\t');
      expect(event.description, '  ');
    });
  });
}
