
import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:mocktail/mocktail.dart';
import 'package:robspace_mobile/services/auth_service.dart';
import 'package:robspace_mobile/services/google_sign_in_client.dart';

class MockFirebaseAuth extends Mock implements FirebaseAuth {}

class MockUser extends Mock implements User {}

class MockGoogleSignInClient extends Mock
    implements GoogleSignInClient {}

void main() {
  late MockFirebaseAuth mockFirebaseAuth;
  late MockGoogleSignInClient mockGoogleSignInClient;
  late AuthService authService;

  setUp(() {
    mockFirebaseAuth = MockFirebaseAuth();
    mockGoogleSignInClient = MockGoogleSignInClient();

    when(() => mockGoogleSignInClient.signOut())
        .thenAnswer((_) async {});

    authService = AuthService(
      firebaseAuth: mockFirebaseAuth,
      googleSignInClient: mockGoogleSignInClient,
    );
  });

  group('AuthService Tests', () {
    test('Logout berhasil memanggil Firebase signOut', () async {
      when(() => mockFirebaseAuth.signOut())
          .thenAnswer((_) async {});

      await authService.logout();

      verify(() => mockFirebaseAuth.signOut()).called(1);
      verify(() => mockGoogleSignInClient.signOut()).called(1);
    });

    test('Logout meneruskan error dari Firebase', () async {
      when(() => mockFirebaseAuth.signOut())
          .thenThrow(Exception('Logout gagal'));

      await expectLater(
        authService.logout(),
        throwsA(isA<Exception>()),
      );

      verifyNever(() => mockGoogleSignInClient.signOut());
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
