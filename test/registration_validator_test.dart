
import 'package:flutter_test/flutter_test.dart';
import 'package:robspace_mobile/features/events/domain/registration_validator.dart';

void main() {
  group('RegistrationValidator - Nama', () {
    test('menolak nama kosong', () {
      expect(RegistrationValidator.validateName(''), 'Nama wajib diisi.');
    });

    test('menolak nama null', () {
      expect(RegistrationValidator.validateName(null), 'Nama wajib diisi.');
    });

    test('menolak nama yang hanya berisi spasi', () {
      expect(RegistrationValidator.validateName('   '), 'Nama wajib diisi.');
    });

    test('menolak nama satu karakter', () {
      expect(RegistrationValidator.validateName('A'), 'Nama minimal 2 karakter.');
    });

    test('menerima nama dua karakter', () {
      expect(RegistrationValidator.validateName('AB'), isNull);
    });

    test('menerima nama valid', () {
      expect(RegistrationValidator.validateName('Defis'), isNull);
    });

    test('menerima nama dengan spasi di awal dan akhir', () {
      expect(RegistrationValidator.validateName(' Defis '), isNull);
    });

    test('menolak nama lebih dari 50 karakter', () {
      expect(RegistrationValidator.validateName('A' * 51), 'Nama maksimal 50 karakter.');
    });

    test('menerima nama tepat 50 karakter', () {
      expect(RegistrationValidator.validateName('A' * 50), isNull);
    });

    test('menerima nama tiga karakter', () {
      expect(RegistrationValidator.validateName('ABC'), isNull);
    });

    test('menerima nama dengan angka', () {
      expect(RegistrationValidator.validateName('Defis23'), isNull);
    });

    test('menerima nama dengan tanda hubung', () {
      expect(RegistrationValidator.validateName('Defis-J'), isNull);
    });

    test('menerima nama dengan apostrof', () {
      expect(RegistrationValidator.validateName("D'Angelo"), isNull);
    });

    test('menolak nama 51 karakter', () {
      expect(RegistrationValidator.validateName('B' * 51), 'Nama maksimal 50 karakter.');
    });

    test('menerima nama dengan spasi di tengah', () {
      expect(RegistrationValidator.validateName('Defis Charles'), isNull);
    });

    test('menerima nama dengan tab di tengah', () {
      expect(RegistrationValidator.validateName('Defis\tCharles'), isNull);
    });

    test('menolak nama satu karakter setelah trim', () {
      expect(RegistrationValidator.validateName(' A'), 'Nama minimal 2 karakter.');
    });

    test('menerima nama 49 karakter', () {
      expect(RegistrationValidator.validateName('C' * 49), isNull);
    });

    test('menerima nama 48 karakter', () {
      expect(RegistrationValidator.validateName('D' * 48), isNull);
    });
  });

  group('RegistrationValidator - Email', () {
    test('menolak email kosong', () {
      expect(RegistrationValidator.validateEmail(''), 'Email wajib diisi.');
    });

    test('menolak email null', () {
      expect(RegistrationValidator.validateEmail(null), 'Email wajib diisi.');
    });

    test('menolak email hanya berisi spasi', () {
      expect(RegistrationValidator.validateEmail('   '), 'Email wajib diisi.');
    });

    test('menolak email tanpa tanda @', () {
      expect(RegistrationValidator.validateEmail('defis.example.com'), 'Format email tidak valid.');
    });

    test('menolak email tanpa domain', () {
      expect(RegistrationValidator.validateEmail('defis@'), 'Format email tidak valid.');
    });

    test('menolak email tanpa ekstensi domain', () {
      expect(RegistrationValidator.validateEmail('defis@example'), 'Format email tidak valid.');
    });

    test('menolak email dengan spasi', () {
      expect(RegistrationValidator.validateEmail('defis @example.com'), 'Format email tidak valid.');
    });

    test('menolak email tanpa nama pengguna', () {
      expect(RegistrationValidator.validateEmail('@example.com'), 'Format email tidak valid.');
    });

    test('menerima email valid', () {
      expect(RegistrationValidator.validateEmail('defis@example.com'), isNull);
    });

    test('menerima email dengan subdomain', () {
      expect(RegistrationValidator.validateEmail('defis@mail.example.com'), isNull);
    });

    test('menerima email dengan huruf kapital', () {
      expect(RegistrationValidator.validateEmail('DEFIS@EXAMPLE.COM'), isNull);
    });

    test('menerima email dengan angka', () {
      expect(RegistrationValidator.validateEmail('defis123@example.com'), isNull);
    });

    test('menerima email dengan spasi di luar alamat', () {
      expect(RegistrationValidator.validateEmail(' defis@example.com '), isNull);
    });

    test('menerima email dengan tanda titik', () {
      expect(RegistrationValidator.validateEmail('defis.charles@example.com'), isNull);
    });

    test('menerima email dengan tanda plus', () {
      expect(RegistrationValidator.validateEmail('defis+event@example.com'), isNull);
    });

    test('menerima email dengan angka pada domain', () {
      expect(RegistrationValidator.validateEmail('defis@mail123.com'), isNull);
    });

    test('menolak email dengan dua tanda @', () {
      expect(RegistrationValidator.validateEmail('defis@@example.com'), 'Format email tidak valid.');
    });

    test('menolak email tanpa nama domain', () {
      expect(RegistrationValidator.validateEmail('defis@.com'), 'Format email tidak valid.');
    });

    test('menolak email dengan domain berakhiran titik', () {
      expect(RegistrationValidator.validateEmail('defis@example.com.'), 'Format email tidak valid.');
    });

    test('menolak email dengan spasi di domain', () {
      expect(RegistrationValidator.validateEmail('defis@example .com'), 'Format email tidak valid.');
    });

    test('menolak email dengan titik di awal', () {
      expect(RegistrationValidator.validateEmail('.defis@example.com'), 'Format email tidak valid.');
    });

    test('menerima email dengan underscore', () {
      expect(RegistrationValidator.validateEmail('defis_charles@example.com'), isNull);
    });

    test('menerima email dengan tanda hubung pada domain', () {
      expect(RegistrationValidator.validateEmail('defis@mail-server.com'), isNull);
    });
  });
}
