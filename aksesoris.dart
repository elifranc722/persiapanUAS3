import 'product.dart';

class Aksesoris extends Produk {
  String jenis;

  Aksesoris({
    required super.id,
    required super.nama,
    required super.harga,
    required this.jenis,
  });

  String get getjenis => jenis;

  set setjenis(String jenis) {
    this.jenis = jenis;
  }

  @override
  void tampilkanInfo() {
    print("Aksesoris");
  }
}