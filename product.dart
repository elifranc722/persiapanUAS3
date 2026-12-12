abstract class Produk {
  int id;
  String nama;
  double harga;

  Produk({
    required this.id,
    required this.nama,
    required this.harga,
  });

  int get getid => id;
  String get getnama => nama;
  double get getharga => harga;

  set setid(int id) => this.id = id;
  set setnama(String nama) => this.nama = nama;
  set setharga(double harga) => this.harga = harga;

  void tampilkanInfo();
}