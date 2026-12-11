
import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:mocktail/mocktail.dart';
import 'package:robspace_mobile/services/auth_service.dart';

class MockFirebaseAuth extends Mock implements FirebaseAuth {}

class MockUser extends Mock implements User {}

void main() {
  late MockFirebaseAuth mockFirebaseAuth;
  late AuthService authService;

  setUp(() {
    mockFirebaseAuth = MockFirebaseAuth();
    authService = AuthService(firebaseAuth: mockFirebaseAuth);
  });

  group('AuthService Tests', () {
    test('Logout berhasil memanggil Firebase signOut', () async {
      when(() => mockFirebaseAuth.signOut())
          .thenAnswer((_) async {});

      await authService.logout();

      verify(() => mockFirebaseAuth.signOut()).called(1);
    });

    test('Logout meneruskan error dari Firebase', () async {
      when(() => mockFirebaseAuth.signOut())
          .thenThrow(Exception('Logout gagal'));

      expect(
        () => authService.logout(),
        throwsA(isA<Exception>()),
      );
    });

    test('CurrentUser mengembalikan user ketika sudah login', () {
      final mockUser = MockUser();

      when(() => mockFirebaseAuth.currentUser)
          .thenReturn(mockUser);

      expect(authService.currentUser, same(mockUser));
    });

   test('CurrentUser mengembalikan null ketika belum login', () {
  when(() => mockFirebaseAuth.currentUser).thenReturn(null);

  expect(authService.currentUser, isNull);
});

    test('CurrentUser mengambil data terbaru dari Firebase', () {
      final mockUser = MockUser();

      when(() => mockFirebaseAuth.currentUser)
          .thenReturn(mockUser);

      expect(authService.currentUser, same(mockUser));

      when(() => mockFirebaseAuth.currentUser).thenReturn(null);

      expect(authService.currentUser, isNull);
    });
  });
}
