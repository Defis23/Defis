
class RegistrationValidator {
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Nama wajib diisi.';
    }

    final name = value.trim();

    if (name.length < 2) {
      return 'Nama minimal 2 karakter.';
    }

    if (name.length > 50) {
      return 'Nama maksimal 50 karakter.';
    }

    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email wajib diisi.';
    }

    final email = value.trim();

    final emailPattern = RegExp(
      r'^[A-Za-z0-9!#$%&\x27*+/=?^_`{|}~-][A-Za-z0-9.!#$%&\x27*+/=?^_`{|}~-]*@[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)+$',
    );

    if (!emailPattern.hasMatch(email)) {
      return 'Format email tidak valid.';
    }

    return null;
  }
}
