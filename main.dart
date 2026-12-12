import 'product.dart';
import 'aksesoris.dart';
import 'smartphone.dart';
import 'dart:io';

void main(){
    bool jalan = true;
    var nomor = 1;
    List<Produk> Katalog = [];

    tampilmenu(){
        print('===== TECHNO STORE =====');
        print('1. Tambah Produk');
        print('2. Lihat Katalog');
        print('3. Hapus Produk');
        print('4. Keluar');
    }

    tambahproduk(){
        print('===== TAMBAH PRODUK =====');
        print('1. Smartphone');
        print('2. Aksesoris');

        stdout.write('Pilih Jenis (1/2): ');
        var pilih_jenis = int.parse(stdin.readLineSync()!);
            
        if(pilih_jenis == 1){
            var diskon_produk = 0;

            stdout.write('Masukkan Nama Smartphone: ');
            var nama_produk = stdin.readLineSync()!;
            stdout.write('Masukkan Harga Smartphone: ');
            var harga_produk = double.parse(stdin.readLineSync()!);
            stdout.write('Masukkan Merek Smartphone: ');
            var merek_produk = stdin.readLineSync()!;
            stdout.write('Presentase Diskon: ');
            diskon_produk = int.parse(stdin.readLineSync()!);
            
            var produk_baru = Smartphone(
                id: nomor,
                nama: nama_produk,
                harga: harga_produk,
                merek: merek_produk,
            );

            produk_baru.setnominalDiskon = produk_baru.hitungDiskon(diskon_produk, harga_produk);
            produk_baru.sethargaAkhir = produk_baru.hitungHargaAkhir(diskon_produk, harga_produk);

            Katalog.add(produk_baru);
        } else if(pilih_jenis == 2){
            stdout.write('Masukkan Nama Aksesoris: ');
            var nama_produk = stdin.readLineSync()!;
            stdout.write('Masukkan Harga Aksesoris: ');
            var harga_produk = double.parse(stdin.readLineSync()!);
            stdout.write('Masukkan jenis Aksesoris: ');
            var jenis_produk = stdin.readLineSync()!;

            var produk_baru = Aksesoris(
                id: nomor,
                nama: nama_produk,
                harga: harga_produk,
                jenis: jenis_produk,
            );
            Katalog.add(produk_baru);
        }
        print('====== PRODUK BERHASIL DITAMBAHKAN! =====');
        nomor++;
    }
    lihatkatalog(){
        var nomor = 1;
        if(Katalog.isEmpty){
            print('===== !!!KATALOG MASIH KOSONG!!! =====');
        } else {
            for(var elements in Katalog){
                if(elements is Smartphone){
                    double presentase_diskon = ((elements.getharga - elements.gethargaAkhir)/elements.getharga) * 100;

                    print('${nomor}. \t ID: ${elements.getid}');
                    print('\t Nama: ${elements.getnama}');
                    print('\t Merek: ${elements.getmerek}');
                    print('\t Harga Awal: ${elements.getharga}');
                    print('\t Diskon: ${presentase_diskon > 0 ? '$presentase_diskon %' : 'Tidak Ada Diskon!'}');
                    print('\t Nominal Diskon: Rp${elements.getnominalDiskon}');
                    print('\t Nama: Rp${elements.gethargaAkhir}');
                } else if (elements is Aksesoris){
                    print('${nomor}. \t ID: ${elements.getid}');
                    print('\t Nama: ${elements.getnama}');
                    print('\t Jenis: ${elements.getjenis}');
                    print('\t Harga Awal: ${elements.getharga}');
                    print('\t Diskon: Diskon Tidak Tersedia!');
                }
            nomor++;    
            }
        }
    }
    hapusproduk(){
        lihatkatalog();
        if(Katalog.length > 0){
            stdout.write('Silahkan Masukkan ID produk yang ingin dihapus: ');
            var pilihan_hapus = int.parse(stdin.readLineSync()!);

            var posisi = -1;
            var produk_terpilih;
            
                for(var i = 0; i < Katalog.length; i++){
                    if(Katalog[i].getid == pilihan_hapus){
                        posisi = i;
                        produk_terpilih = Katalog[i]; 
                    }
                }
                
            if(posisi == -1){
                print('Produk Tidak Ditemukan!');
            } else {
                stdout.write('Apakah Anda yakin ingin menghapus ${produk_terpilih.getnama}? (ya/tidak): ');
                var verif_hapus = stdin.readLineSync()!;

                if(verif_hapus.toLowerCase() == 'ya'){
                    Katalog.removeAt(posisi);
                    print('Produk tersebut telah dihapus!');
                } else {
                    print('Penghapusan produk dibatalkan!');
                }
            }
        }
    }

    while(jalan == true){
        tampilmenu();
        stdout.write('Pilih Menu (1/2/3/4): ');
        var pilihmenu = int.parse(stdin.readLineSync()!);

        switch(pilihmenu){
            case 1:
            tambahproduk();
            break;
            case 2:
            lihatkatalog();
            break;
            case 3:
            hapusproduk();
            break;
            case 4:
            exit(0);
            default:
            print('Pilihan menu yang Anda masukkan tidak valid!');
        }
    }
}