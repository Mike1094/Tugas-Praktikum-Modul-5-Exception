void main() {
  print("\n******** MENGGUNAKAN MULTIPLE CATCH ********\n");
  try {
    List<int> array = List.filled(5, 0);
    var huruf = "John";
    var angka = int.parse(huruf);
    array[9] = angka; // penyebab exception (indeks ke-9 tidak ada, hanya 0–8)
    print("Panjang array: ${array.length}");
    print("Pernyataan dalam blok try setelah bebas dari exception.");
  } on RangeError catch (e) {
    print(
      "RangeError: Anda mengakses array di luar indeks yang dideklarasikan.",
    );
    print("Detail error: $e");
  } on ArgumentError catch (e) {
    print("ArgumentError: Anda membuat array dengan ukuran yang salah.");
    print("Detail error: $e");
  } catch (e) {
    print("Exception umum: ${e.runtimeType} → $e");
  }
  print("\nPernyataan di luar blok try-catch.");
}
