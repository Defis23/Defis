
import 'package:flutter_test/flutter_test.dart';
import 'package:robspace_mobile/models/user_model.dart';

void main() {
  group('UserModel Tests', () {
    test('Berhasil membuat UserModel', () {
      const user = UserModel(
        name: 'Defis',
        email: 'defis@example.com',
      );

      expect(user, isA<UserModel>());
    });

    test('Nama pengguna tersimpan dengan benar', () {
      const user = UserModel(
        name: 'Defis',
        email: 'defis@example.com',
      );

      expect(user.name, 'Defis');
    });

    test('Email pengguna tersimpan dengan benar', () {
      const user = UserModel(
        name: 'Defis',
        email: 'defis@example.com',
      );

      expect(user.email, 'defis@example.com');
    });

    test('Nama kosong tetap dapat dibuat', () {
      const user = UserModel(
        name: '',
        email: 'defis@example.com',
      );

      expect(user.name, isEmpty);
    });

    test('Email kosong tetap dapat dibuat', () {
      const user = UserModel(
        name: 'Defis',
        email: '',
      );

      expect(user.email, isEmpty);
    });

    test('Nama dan email kosong tetap dapat dibuat', () {
      const user = UserModel(
        name: '',
        email: '',
      );

      expect(user.name, isEmpty);
      expect(user.email, isEmpty);
    });

    test('Mendukung nama dengan spasi', () {
      const user = UserModel(
        name: 'Charles Defis',
        email: 'charles@example.com',
      );

      expect(user.name, 'Charles Defis');
    });

    test('Mendukung email dengan huruf kapital', () {
      const user = UserModel(
        name: 'Defis',
        email: 'DEFIS@EXAMPLE.COM',
      );

      expect(user.email, 'DEFIS@EXAMPLE.COM');
    });
  });
}
