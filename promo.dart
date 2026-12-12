mixin Promo {
  double _nominalDiskon = 0;
  double _hargaAkhir = 0;

  double hitungDiskon(int persen, double harga) {
    return harga * persen / 100;
  }

  double hitungHargaAkhir(int persen, double harga) {
    return harga - hitungDiskon(persen, harga);
  }

  double get getnominalDiskon => _nominalDiskon;
  double get gethargaAkhir => _hargaAkhir;

  set setnominalDiskon(double diskon) {
    _nominalDiskon = diskon;
  }

  set sethargaAkhir(double harga) {
    _hargaAkhir = harga;
  }
}