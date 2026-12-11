import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:robspace_mobile/features/events/data/registration_repository.dart';

void main() {
  late RegistrationRepository repository;
  late List<Map<String, dynamic>> savedRegistrations;

  setUp(() {
    savedRegistrations = [];

    repository = RegistrationRepository(
      currentUserId: () => 'user-123',
      saveRegistration: (data) async {
        savedRegistrations.add(data);
      },
    );
  });

  group('RegistrationRepository tests', () {
    test('Pengguna belum login tidak dapat mendaftar', () async {
      final unauthenticatedRepository = RegistrationRepository(
        currentUserId: () => null,
        saveRegistration: (data) async {
          savedRegistrations.add(data);
        },
      );

      await expectLater(
        unauthenticatedRepository.register(
          eventId: 'event-001',
          eventName: 'ROBSPACE NIGHT',
          name: 'Defis',
          email: 'defis@email.com',
        ),
        throwsA(isA<StateError>()),
      );

      expect(savedRegistrations, isEmpty);
    });

    test('Berhasil menyimpan pendaftaran event', () async {
      await repository.register(
        eventId: 'event-001',
        eventName: 'ROBSPACE NIGHT',
        name: 'Defis',
        email: 'defis@email.com',
      );

      expect(savedRegistrations.length, 1);
    });

    test('Data pendaftaran menggunakan informasi yang benar', () async {
      await repository.register(
        eventId: 'event-001',
        eventName: 'ROBSPACE NIGHT',
        name: 'Defis',
        email: 'defis@email.com',
      );

      final captured = savedRegistrations.single;

      expect(captured['eventId'], 'event-001');
      expect(captured['eventName'], 'ROBSPACE NIGHT');
      expect(captured['userId'], 'user-123');
      expect(captured['name'], 'Defis');
      expect(captured['email'], 'defis@email.com');
      expect(captured['registeredAt'], isA<FieldValue>());
    });

    test('Nama dan email dihapus spasi awal dan akhir', () async {
      await repository.register(
        eventId: 'event-001',
        eventName: 'ROBSPACE NIGHT',
        name: '  Defis  ',
        email: '  defis@email.com  ',
      );

      final captured = savedRegistrations.single;

      expect(captured['name'], 'Defis');
      expect(captured['email'], 'defis@email.com');
    });

    test('FirebaseException diterjemahkan menjadi Exception', () async {
      final firebaseError = FirebaseException(
        plugin: 'cloud_firestore',
        code: 'permission-denied',
        message: 'Access denied',
      );

      final errorRepository = RegistrationRepository(
        currentUserId: () => 'user-123',
        saveRegistration: (data) async {
          throw firebaseError;
        },
      );

      await expectLater(
        errorRepository.register(
          eventId: 'event-001',
          eventName: 'ROBSPACE NIGHT',
          name: 'Defis',
          email: 'defis@email.com',
        ),
        throwsA(
          predicate(
            (error) =>
                error is Exception &&
                error.toString().contains('permission-denied'),
          ),
        ),
      );
    });

    test('Error umum diteruskan kembali', () async {
      final error = Exception('Unexpected error');

      final errorRepository = RegistrationRepository(
        currentUserId: () => 'user-123',
        saveRegistration: (data) async {
          throw error;
        },
      );

      await expectLater(
        errorRepository.register(
          eventId: 'event-001',
          eventName: 'ROBSPACE NIGHT',
          name: 'Defis',
          email: 'defis@email.com',
        ),
        throwsA(same(error)),
      );
    });
  });
}
