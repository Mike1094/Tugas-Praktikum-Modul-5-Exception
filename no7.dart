import 'dart:io';

class LoginException implements Exception {
  final String message;

  LoginException(this.message);

  @override
  String toString() {
    return message;
  }
}

void validateInput(String? input) {
  if (input == null || input.isEmpty) {
    throw LoginException("Login Failed, Username/Password Tidak Boleh Kosong");
  }

  final regEx = RegExp(r'^[a-zA-Z0-9]+$');

  if (!regEx.hasMatch(input)) {
    throw LoginException("Login Failed, Username/Password Salah");
  }
}

void main() {
  print("--- Selamat Datang di Sistem Login ---");
  try {
    print("Masukkan Username: ");
    String? username = stdin.readLineSync();

    print("Masukkan Password: ");
    String? password = stdin.readLineSync();

    validateInput(username);
    validateInput(password);

    print("\n===============================");
    print("Login Berhasil! Selamat datang, $username.");
    print("===============================");
  } 
  on LoginException catch (e) {
    print("\n[!] Terjadi Kesalahan: $e");
  } 
  catch (e) {
    print("\n[!] Terjadi error tidak terduga: $e");
  } 
  finally {
    print("\n--- Proses otentikasi selesai ---");
  }
}