import 'dart:io';

class InputKosongException implements Exception {
  String toString() => "Error: Input tidak boleh kosong!";
}

class FormatSalahException implements Exception {
  String toString() => "Error: Format input salah!";
}

class NilaiTidakValidException implements Exception {
  String toString() => "Error: Nilai angka tidak valid!";
}

void main() {
  try {
    stdout.write("Masukkan judul film: ");
    String? judul = stdin.readLineSync();
    if (judul == null || judul.isEmpty) throw InputKosongException();

    stdout.write("Masukkan tahun rilis: ");
    int tahun = int.parse(stdin.readLineSync()!);
    if (tahun < 1900 || tahun > 2025) throw NilaiTidakValidException();

    stdout.write("Masukkan durasi (menit): ");
    int durasi = int.parse(stdin.readLineSync()!);
    if (durasi <= 0) throw NilaiTidakValidException();

    print("\nData Film:");
    print("Judul : $judul");
    print("Tahun : $tahun");
    print("Durasi: $durasi menit");
  } on InputKosongException catch (e) {
    print(e);
  } on FormatException catch (e) {
    print("Error: Format input salah (${e.message})");
  } on NilaiTidakValidException catch (e) {
    print(e);
  } finally {
    print("\nProgram selesai dijalankan.");
  }
}
