import 'dart:io';

class FilmDataException implements Exception {
  final String message;

  FilmDataException(this.message);

  @override
  String toString() {
    return 'FilmDataException: $message';
  }
}

void main() {
  try {
    print("=== Program Pengelola Data Film ===");

    print("Masukkan Judul Film: ");
    String? judul = stdin.readLineSync();

    if (judul == null || judul.trim().isEmpty) {
      throw FilmDataException("Judul film tidak boleh kosong!");
    }

    print("Masukkan Tahun Rilis: ");
    String? tahunStr = stdin.readLineSync();
    if (tahunStr == null || tahunStr.trim().isEmpty) {
      throw FilmDataException("Tahun rilis tidak boleh kosong!");
    }

    int tahunRilis = int.parse(tahunStr);

    if (tahunRilis < 1888) {
      throw FilmDataException("Tahun rilis tidak valid (terlalu lampau)!");
    }

    print("Masukkan Durasi (menit): ");
    String? durasiStr = stdin.readLineSync();
    if (durasiStr == null || durasiStr.trim().isEmpty) {
      throw FilmDataException("Durasi tidak boleh kosong!");
    }

    int durasi = int.parse(durasiStr);

    if (durasi <= 0) {
      throw FilmDataException("Durasi harus lebih dari 0 menit!");
    }

    print("\n--- Data Film Berhasil Disimpan ---");
    print("Judul  : $judul");
    print("Tahun  : $tahunRilis");
    print("Durasi : $durasi menit");
  }
  on FilmDataException catch (e) {
    print("\n[ERROR VALIDASI] Kesalahan Data Film: ${e.message}");
  } 
  on FormatException catch (e) {
    print("\n[ERROR FORMAT] Input Tidak Sesuai: Tahun dan durasi harus berupa angka.");
  } 
  on IOException catch (e) {
    print("\n[ERROR I/O] Terjadi masalah saat membaca input: $e");
  } 
  catch (e) {
     print("\n[ERROR TIDAK DIKENALI] Terjadi kesalahan: $e");
  }
  finally {
    print("\n========================================");
    print("Program pengelolaan data film selesai dijalankan.");
  }
}