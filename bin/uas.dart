import 'dart:io';
import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';
void main(){
  var jalan = true;
  List<Produk> katalog = [];
  int nomor = 1;
    void menu() {
    print('===============================');
    print('--Supermarket Mei Ling--');
    print('===============================');
    print('1. Tambah Produk');
    print('2. Lihat Produk');
    print('3. Hapus Produk');
    print('4. Keluar');
    print('===============================');
    print('Pilih menu: ');
  }

  void tambahProduk() {
    print('===============================');
    print('1. Produk Susu Streril');
    print('2. Produk Susu UHT');
    print('===============================');
    print('Pilih Produk (1/2): ');
    int? pilihtambah = int.parse(stdin.readLineSync()??'0');
    switch(pilihtambah){
      case 1:
        print('Nama Produk Susu Streril : ');
        String? namaProdukSteril = stdin.readLineSync()??'';
        print('Harga Produk Susu Streril : ');
        double? hargaProdukSteril = double.parse(stdin.readLineSync()??'0');
        print('Kemasan Produk Susu Steril (1. Kaca / 2. Kaleng) : ');
        int? kemasanProdukSteril = int.parse(stdin.readLineSync()??'0');
        print('Apakah ada Diskon (ya/tidak) : ');
        String? verifDiskon = stdin.readLineSync()??'';
        int diskon = 0;
        if(verifDiskon == 'ya'){
          print('Berapa persen diskon ? (tanpa %): ');
          diskon = int.parse(stdin.readLineSync()??'0');
        }
        String kemasan;
        if(kemasanProdukSteril == 1){
          kemasan = 'Kaca';
        }else if(kemasanProdukSteril == 2){
          kemasan = 'Kaleng';
        }else{
          kemasan = '';
        }
        var produkBaru = Produksususteril(
          id: nomor,
          nama: namaProdukSteril,
          harga: hargaProdukSteril,
          kemasan: kemasan,
        ); 

        if(diskon > 0){
          produkBaru.sethargadiskon = produkBaru.hargaDiskon(
            diskon,produkBaru.getharga,
          );
        }
        katalog.add(produkBaru);
        break;
      case 2:
        print('Nama Produk Susu UHT : ');
        String? namaProdukUHT = stdin.readLineSync()??'';
        print('Harga Produk Susu UHT : ');
        double? hargaProdukUHT = double.parse(stdin.readLineSync()??'0');
        print('Rasa Produk Susu UHT : ');
        String? rasaProdukUHT = stdin.readLineSync()??'';
        var produkBaru = Produksusuuht(
          id: nomor,
          nama: namaProdukUHT,
          harga: hargaProdukUHT,
          rasa: rasaProdukUHT,
        );
        katalog.add(produkBaru);
        break;
      default:
        print('Menu tidak tersedia, silakan pilih menu yang tersedia.');
    }
    nomor++;
    print('Produk berhasil ditambahkan');
  }

  void lihatProduk(){
    print('===============================');
    print('Daftar Produk');
    print('===============================');
    if(katalog.isEmpty){
      print('Belum ada produk yang ditambahkan.');
    }else{
      for(var produk in katalog){
        print('ID: ${produk.getid} | Nama: ${produk.getnama} | Harga: ${produk.getharga} | ${produk is Produksususteril ? 'Kemasan : ${produk.getkemasan}' : produk is Produksusuuht ? 'Rasa : ${produk.getrasa}' : ''}');
      }
      nomor++;
    }
  }

  void hapusProduk(){
    print('===============================');
    print('Hapus Produk');
    print('===============================');
    if(katalog.isEmpty){
      print('Belum ada produk yang ditambahkan.');
    }else{
      print('Masukkan ID produk yang ingin dihapus: ');
      int? idProduk = int.parse(stdin.readLineSync()??'0');
        var indexProdukDihapus = katalog.indexWhere(
        (produk) => produk.getid == idProduk,
      );
      if(indexProdukDihapus != -1){
        katalog.removeAt(indexProdukDihapus);
        print('Produk berhasil dihapus.');
      }else{
        print('Produk dengan ID tersebut tidak ditemukan.');
      }
    }
  }

  do{
    menu();
    int? pilih = int.parse(stdin.readLineSync()??'0');
    switch(pilih){
      case 1:
        tambahProduk();
        break;
      case 2:
        lihatProduk();
        break;
      case 3:
        hapusProduk();
        break;
      case 4:
        print('Terima kasih telah menggunakan program ini.');
        jalan = false;
        break;
      default:
        print('Menu tidak tersedia, silakan pilih menu yang tersedia.');
    }
  }while(jalan == true);
}