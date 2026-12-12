import 'product.dart';
import 'promo.dart';

class Smartphone extends Produk with Promo {
  String merek;

  Smartphone({
    required super.id,
    required super.nama,
    required super.harga,
    required this.merek,
  });

  String get getmerek => merek;

  set setmerek(String merek) {
    this.merek = merek;
  }

  @override
  void tampilkanInfo() {
    print("Smartphone");
  }
}