import 'dart:io';

class LoginException implements Exception {
  final String message;
  LoginException(this.message);

  @override
  String toString() => "Login Failed: $message";
}

void main() {
  const usernameBenar = "admin";
  const passwordBenar = "12345";

  try {
    stdout.write("Masukkan username: ");
    String? username = stdin.readLineSync();

    stdout.write("Masukkan password: ");
    String? password = stdin.readLineSync();

    if (username == null || password == null || username.isEmpty || password.isEmpty) {
      throw LoginException("Username/Password tidak boleh kosong");
    }

    if (username.contains(RegExp(r'[^\w]')) || password.contains(RegExp(r'[^\w]'))) {
      throw LoginException("Username/Password mengandung karakter tidak valid");
    }

    if (username != usernameBenar || password != passwordBenar) {
      throw LoginException("Username atau Password Salah");
    }

    print("Login Berhasil! Selamat datang, $username!");
  } on LoginException catch (e) {
    print(e);
  } finally {
    print("Program login selesai dijalankan.");
  }
}
