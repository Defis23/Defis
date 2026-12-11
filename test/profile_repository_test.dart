
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:robspace_mobile/features/profile/data/profile_repository.dart';
import 'package:robspace_mobile/services/auth_service.dart';

class MockAuthService extends Mock implements AuthService {}

void main() {
  late MockAuthService mockAuthService;
  late ProfileRepository repository;

  setUp(() {
    mockAuthService = MockAuthService();
    repository = ProfileRepository(authService: mockAuthService);
  });

  group('ProfileRepository Tests', () {
    test('Logout berhasil dipanggil', () async {
      when(() => mockAuthService.logout()).thenAnswer((_) async {});

      await repository.logout();

      verify(() => mockAuthService.logout()).called(1);
    });

    test('Logout hanya dipanggil satu kali', () async {
      when(() => mockAuthService.logout()).thenAnswer((_) async {});

      await repository.logout();

      verify(() => mockAuthService.logout()).called(1);
      verifyNoMoreInteractions(mockAuthService);
    });

    test('Error logout diteruskan ke pemanggil', () async {
      when(() => mockAuthService.logout()).thenThrow(
        Exception('Logout gagal'),
      );

      expect(
        () => repository.logout(),
        throwsA(isA<Exception>()),
      );
    });

    test('Logout menunggu proses AuthService selesai', () async {
      var logoutSelesai = false;

      when(() => mockAuthService.logout()).thenAnswer((_) async {
        await Future<void>.delayed(
          const Duration(milliseconds: 20),
        );
        logoutSelesai = true;
      });

      await repository.logout();

      expect(logoutSelesai, isTrue);
    });
  });
}
