
import 'dart:io'; // Mengimpor library dart:io untuk menerima input keyboard dan menampilkan output ke terminal.

import 'produk.dart'; // Mengimpor file yang berisi class induk Produk.
import 'produksususteril.dart'; // Mengimpor file yang berisi class turunan Produksususteril.
import 'produksusuuht.dart'; // Mengimpor file yang berisi class turunan Produksusuuht.

void main() { // Fungsi utama yang pertama kali dijalankan ketika program dimulai.
  bool jalan = true; // Membuat variabel boolean untuk mengatur apakah program masih berjalan atau berhenti.
  List<Produk> katalog = []; // Membuat List kosong yang dapat menyimpan banyak object dari class Produk dan class turunannya.
  int nomor = 1; // Membuat nomor ID awal untuk setiap produk, dimulai dari angka 1.

  tampilmenu() { // Membuat function untuk menampilkan menu utama program.
    stdout.writeln('=========================='); // Menampilkan garis pembatas dan berpindah ke baris baru.
    stdout.writeln('--Supermarket Apa Adanya--'); // Menampilkan nama supermarket.
    stdout.writeln('=========================='); // Menampilkan garis pembatas.
    stdout.writeln('1. Tambah Produk'); // Menampilkan pilihan untuk menambahkan produk.
    stdout.writeln('2. Lihat Produk'); // Menampilkan pilihan untuk melihat daftar produk.
    stdout.writeln('3. Hapus Produk'); // Menampilkan pilihan untuk menghapus produk.
    stdout.writeln('=========================='); // Menampilkan garis pembatas.
  }

  tambahproduk() { // Membuat function untuk menambahkan produk baru ke dalam katalog.
    stdout.writeln('-- Tambah Produk --'); // Menampilkan judul menu tambah produk.
    stdout.writeln('=========================='); // Menampilkan garis pembatas.
    stdout.writeln('1. Produk Susu Steril'); // Menampilkan pilihan produk susu steril.
    stdout.writeln('2. Produk Susu UHT'); // Menampilkan pilihan produk susu UHT.
    stdout.writeln('=========================='); // Menampilkan garis pembatas.
    stdout.write('Pilih Produk (1/2): '); // Meminta pengguna memilih jenis produk tanpa berpindah baris.
    var input = int.parse(stdin.readLineSync()!); // Membaca input pengguna dan mengubahnya dari String menjadi Integer. Tanda ! menyatakan bahwa input tidak boleh null.

    switch (input) { // Memeriksa pilihan pengguna untuk menentukan jenis produk yang akan dibuat.
      case 1: // Jika pengguna memilih angka 1, program akan membuat produk susu steril.
        stdout.write('Nama Produk Susu Steril : '); // Meminta pengguna memasukkan nama produk susu steril.
        var inputnama = stdin.readLineSync()!; // Membaca dan menyimpan nama produk dalam variabel inputnama.
        stdout.write('Harga Produk Susu Steril : '); // Meminta pengguna memasukkan harga produk.
        var inputharga = double.parse(stdin.readLineSync()!); // Membaca harga dan mengubah input String menjadi angka Double.
        stdout.write('Kemasan Produk Susu Steril (1. Kaca / 2. Kaleng): '); // Meminta pengguna memilih jenis kemasan.
        var inputkemasan = int.parse(stdin.readLineSync()!); // Membaca pilihan kemasan dan mengubahnya menjadi Integer.
        stdout.write('Apakah ada Diskon (ya/tidak) : '); // Menanyakan apakah produk memiliki diskon.
        var verifdiskon = stdin.readLineSync()!; // Menyimpan jawaban pengguna mengenai diskon.
        var inputdiskon = 0; // Memberikan nilai awal diskon sebesar 0 persen.

        if (verifdiskon == 'ya') { // Memeriksa apakah pengguna menjawab ya.
          stdout.write('Berapa persen diskon ? (tanpa %): '); // Meminta pengguna memasukkan persentase diskon.
          inputdiskon = int.parse(stdin.readLineSync()!); // Membaca dan mengubah persentase diskon menjadi Integer.
        }

        var kemasan; // Membuat variabel untuk menyimpan jenis kemasan produk.

        if (inputkemasan == 1) { // Memeriksa apakah pengguna memilih angka 1.
          kemasan = 'Kaca'; // Jika benar, jenis kemasan diisi dengan Kaca.
        } else if (inputkemasan == 2) { // Jika bukan 1, memeriksa apakah pengguna memilih angka 2.
          kemasan = 'Kaleng'; // Jika benar, jenis kemasan diisi dengan Kaleng.
        } else { // Jika pilihan bukan 1 maupun 2.
          kemasan = ''; // Mengisi variabel kemasan dengan String kosong.
        }

        var produkbaru = Produksususteril( // Membuat object baru dari class Produksususteril menggunakan constructor.
          id: nomor, // Mengirimkan ID produk dari variabel nomor.
          nama: inputnama, // Mengirimkan nama produk yang telah dimasukkan pengguna.
          harga: inputharga, // Mengirimkan harga produk.
          kemasan: kemasan, // Mengirimkan jenis kemasan produk.
        );

        if (inputdiskon > 0) { // Memeriksa apakah produk memiliki diskon lebih dari 0 persen.
          produkbaru.sethargadiskon = produkbaru.hargaDiskon( // Memanggil method hargaDiskon() untuk menghitung harga setelah diskon, lalu menyimpan hasilnya melalui setter.
            inputdiskon, // Mengirimkan persentase diskon yang dimasukkan pengguna.
            produkbaru.getharga, // Mengambil harga asli produk menggunakan getter getharga.
          );
        }

        katalog.add(produkbaru); // Menambahkan object produk susu steril ke dalam List katalog.

        break; // Menghentikan switch agar program tidak melanjutkan ke case berikutnya.

      case 2: // Jika pengguna memilih angka 2, program akan membuat produk susu UHT.
        stdout.write('Nama Produk Susu UHT : '); // Meminta pengguna memasukkan nama produk UHT.
        var inputnama = stdin.readLineSync()!; // Membaca dan menyimpan nama produk UHT.
        stdout.write('Harga Produk Susu UHT : '); // Meminta pengguna memasukkan harga produk UHT.
        var inputharga = double.parse(stdin.readLineSync()!); // Membaca harga dan mengubah input menjadi Double.
        stdout.write('Rasa Produk Susu UHT: '); // Meminta pengguna memasukkan rasa produk UHT.
        var inputrasa = stdin.readLineSync()!; // Membaca dan menyimpan rasa produk UHT.

        var produkbaru = Produksusuuht( // Membuat object baru dari class Produksusuuht menggunakan constructor.
          id: nomor, // Mengirimkan ID produk dari variabel nomor.
          nama: inputnama, // Mengirimkan nama produk UHT.
          harga: inputharga, // Mengirimkan harga produk UHT.
          rasa: inputrasa, // Mengirimkan rasa produk UHT.
        );

        katalog.add(produkbaru); // Menambahkan object produk UHT ke dalam List katalog.
        break; // Menghentikan switch setelah proses penambahan produk selesai.

      default: // Dijalankan jika pengguna tidak memilih angka 1 atau 2.
    }

    nomor++; // Menambahkan nilai nomor sebanyak 1 untuk ID produk berikutnya.
    print('Produk berhasil ditambahkan'); // Menampilkan pesan bahwa produk berhasil ditambahkan.
  }

  lihatproduk() { // Membuat function untuk menampilkan seluruh produk yang tersimpan di katalog.
    stdout.writeln('-- Lihat Produk --'); // Menampilkan judul menu lihat produk.
    stdout.writeln('=========================='); // Menampilkan garis pembatas.
    var nomor = 1; // Membuat nomor urut tampilan produk, dimulai dari angka 1. Variabel lokal ini berbeda dari nomor ID di main().

    if (katalog.length == 0) { // Memeriksa apakah jumlah data di dalam katalog sama dengan 0.
      print('Katalog masih kosong'); // Menampilkan pesan jika belum ada produk yang ditambahkan.
    } else { // Dijalankan jika katalog memiliki setidaknya satu produk.
      for (var element in katalog) { // Melakukan perulangan untuk mengambil setiap object produk dari List katalog.

        if (element is Produksususteril) { // Memeriksa apakah object yang sedang dibaca merupakan produk susu steril.
          print(
            '${nomor}. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getkemasan} | ${element.gethargadiskon > 0 ? element.gethargadiskon : 'Tidak ada Diskon'}', // Menampilkan nomor urut, ID, nama, harga, kemasan, dan harga diskon. Ternary memeriksa apakah diskon lebih dari 0. Jika ya, tampilkan harga diskon, jika tidak tampilkan Tidak ada Diskon.
          );

        } else if (element is Produksusuuht) { // Jika bukan produk steril, memeriksa apakah object merupakan produk susu UHT.
          print(
            '${nomor}. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getrasa}', // Menampilkan nomor urut, ID, nama, harga, dan rasa produk UHT.
          );
        }

        nomor++; // Menambahkan nomor urut tampilan sebanyak 1 untuk produk berikutnya.
      }
    }
  }

  hapusproduk() { // Membuat function untuk menghapus produk berdasarkan ID.
    lihatproduk(); // Memanggil function lihatproduk agar pengguna dapat melihat daftar produk sebelum menghapusnya.

    if (katalog.length > 0) { // Memeriksa apakah katalog memiliki lebih dari 0 produk.
      stdout.write('Pilih id produk yang mau dihapus (1/2/3...) : '); // Meminta pengguna memasukkan ID produk yang ingin dihapus.
      var input = int.parse(stdin.readLineSync()!); // Membaca ID yang dimasukkan pengguna dan mengubahnya menjadi Integer.
      var posisi = -1; // Menyimpan posisi index produk. Nilai -1 menandakan produk belum ditemukan.
      var produkterpilih; // Membuat variabel untuk menyimpan object produk yang dipilih pengguna.

      for (var i = 0; i < katalog.length; i++) { // Melakukan perulangan menggunakan index mulai dari 0 sampai jumlah produk dalam katalog.
        if (katalog[i].getid == input) { // Memeriksa apakah ID produk pada index i sama dengan ID yang dimasukkan pengguna.
          produkterpilih = katalog[i]; // Menyimpan object produk yang ditemukan ke dalam variabel produkterpilih.
          posisi = i; // Menyimpan posisi index produk yang ditemukan.
          break; // Menghentikan perulangan karena produk sudah ditemukan.
        }
      }

      if (posisi == -1) { // Memeriksa apakah posisi masih -1, artinya produk tidak ditemukan.
        print('Produk tidak ada dalam list'); // Menampilkan pesan bahwa produk tidak ditemukan.
      } else { // Dijalankan jika produk berhasil ditemukan.
        stdout.write(
          'Apakah Anda yakin hapus produk ${produkterpilih.getnama}? (ya/tidak): ', // Meminta konfirmasi pengguna dengan menampilkan nama produk yang akan dihapus.
        );
        var verifinput = stdin.readLineSync()!; // Membaca jawaban konfirmasi pengguna.

        if (verifinput == 'ya') { // Memeriksa apakah pengguna menyetujui penghapusan.
          katalog.removeAt(posisi); // Menghapus object dari List berdasarkan posisi index yang telah ditemukan.
          print('Produk berhasil dihapus'); // Menampilkan pesan bahwa produk berhasil dihapus.
        } else { // Dijalankan jika pengguna tidak menjawab ya.
          print('Produk tidak jadi dihapus'); // Menampilkan pesan bahwa penghapusan dibatalkan.
        }
      }
    }
  }

  while (jalan == true) { // Memulai perulangan selama variabel jalan masih bernilai true. Berbeda dari do-while, kondisi diperiksa sebelum perintah dijalankan.
    tampilmenu(); // Memanggil function tampilmenu untuk menampilkan menu utama.
    stdout.write('Pilih Menu (1/2/3): '); // Meminta pengguna memasukkan pilihan menu.
    var input = int.parse(stdin.readLineSync()!); // Membaca pilihan menu dan mengubahnya menjadi Integer.

    switch (input) { // Memeriksa angka yang dimasukkan pengguna untuk menentukan function yang akan dijalankan.
      case 1: // Jika pengguna memilih angka 1.
        tambahproduk(); // Memanggil function untuk menambahkan produk baru.
        break; // Menghentikan switch.

      case 2: // Jika pengguna memilih angka 2.
        lihatproduk(); // Memanggil function untuk melihat daftar produk.
        break; // Menghentikan switch.

      case 3: // Jika pengguna memilih angka 3.
        hapusproduk(); // Memanggil function untuk menghapus produk.
        break; // Menghentikan switch.

      default: // Dijalankan jika pengguna memasukkan angka selain 1, 2, atau 3.
    }
  }
}
