
import 'dart:io'; // Mengimpor library dart:io untuk menerima input dari keyboard dan menampilkan output.
import 'produk.dart'; // Mengimpor file yang berisi class induk Produk.
import 'produksususteril.dart'; // Mengimpor class turunan Produksususteril.
import 'produksusuuht.dart'; // Mengimpor class turunan Produksusuuht.

void main() { // Fungsi utama yang pertama kali dijalankan ketika program dimulai.
  var jalan = true; // Variabel untuk mengatur apakah program masih berjalan atau sudah berhenti.
  List<Produk> katalog = []; // Membuat List kosong untuk menyimpan object Produk dan semua turunannya.
  int nomor = 1; // Menentukan ID awal produk, dimulai dari angka 1.

  void menu() { // Membuat function untuk menampilkan menu utama program.
    print('==============================='); // Menampilkan garis pembatas.
    print('--Supermarket Mei Ling--'); // Menampilkan nama supermarket.
    print('==============================='); // Menampilkan garis pembatas.
    print('1. Tambah Produk'); // Menampilkan pilihan untuk menambahkan produk.
    print('2. Lihat Produk'); // Menampilkan pilihan untuk melihat produk.
    print('3. Hapus Produk'); // Menampilkan pilihan untuk menghapus produk.
    print('4. Keluar'); // Menampilkan pilihan untuk keluar dari program.
    print('==============================='); // Menampilkan garis pembatas.
    print('Pilih menu: '); // Meminta pengguna memilih menu yang tersedia.
  }

  void tambahProduk() { // Membuat function untuk menambahkan produk baru ke dalam katalog.
    print('==============================='); // Menampilkan garis pembatas.
    print('1. Produk Susu Streril'); // Menampilkan pilihan produk susu steril.
    print('2. Produk Susu UHT'); // Menampilkan pilihan produk susu UHT.
    print('==============================='); // Menampilkan garis pembatas.
    print('Pilih Produk (1/2): '); // Meminta pengguna memilih jenis produk.

    int? pilihtambah = int.parse(stdin.readLineSync() ?? '0'); // Membaca input pengguna, kemudian mengubahnya menjadi Integer. Jika null, gunakan 0.

    switch (pilihtambah) { // Memeriksa pilihan jenis produk menggunakan switch.
      case 1: // Jika pengguna memilih angka 1, program membuat produk susu steril.
        print('Nama Produk Susu Streril : '); // Meminta pengguna memasukkan nama produk steril.
        String? namaProdukSteril = stdin.readLineSync() ?? ''; // Membaca dan menyimpan nama produk dalam tipe String.

        print('Harga Produk Susu Streril : '); // Meminta pengguna memasukkan harga produk steril.
        double? hargaProdukSteril = double.parse(stdin.readLineSync() ?? '0'); // Membaca harga dan mengubahnya menjadi tipe Double.

        print('Kemasan Produk Susu Steril (1. Kaca / 2. Kaleng) : '); // Meminta pengguna memilih jenis kemasan.
        int? kemasanProdukSteril = int.parse(stdin.readLineSync() ?? '0'); // Membaca pilihan kemasan dan mengubahnya menjadi Integer.

        print('Apakah ada Diskon (ya/tidak) : '); // Menanyakan apakah produk memiliki diskon.
        String? verifDiskon = stdin.readLineSync() ?? ''; // Menyimpan jawaban pengguna dalam variabel verifDiskon.

        int diskon = 0; // Memberikan nilai awal diskon sebesar 0 persen.

        if (verifDiskon == 'ya') { // Memeriksa apakah pengguna menjawab ya.
          print('Berapa persen diskon ? (tanpa %): '); // Meminta pengguna memasukkan persentase diskon.
          diskon = int.parse(stdin.readLineSync() ?? '0'); // Membaca dan menyimpan persentase diskon sebagai Integer.
        }

        String kemasan; // Membuat variabel String untuk menyimpan nama kemasan produk.

        if (kemasanProdukSteril == 1) { // Memeriksa apakah pengguna memilih kemasan nomor 1.
          kemasan = 'Kaca'; // Jika benar, jenis kemasan diisi dengan Kaca.
        } else if (kemasanProdukSteril == 2) { // Jika bukan 1, periksa apakah pengguna memilih nomor 2.
          kemasan = 'Kaleng'; // Jika benar, jenis kemasan diisi dengan Kaleng.
        } else { // Jika pilihan bukan 1 maupun 2.
          kemasan = ''; // Mengisi kemasan dengan String kosong.
        }

        var produkBaru = Produksususteril( // Membuat object baru dari class Produksususteril menggunakan constructor.
          id: nomor, // Mengirimkan nilai ID dari variabel nomor.
          nama: namaProdukSteril, // Mengirimkan nama produk yang telah dimasukkan pengguna.
          harga: hargaProdukSteril, // Mengirimkan harga produk.
          kemasan: kemasan, // Mengirimkan jenis kemasan produk.
        );

        if (diskon > 0) { // Memeriksa apakah produk memiliki diskon lebih dari 0 persen.
          produkBaru.sethargadiskon = produkBaru.hargaDiskon( // Memanggil method hargaDiskon dan menyimpan hasilnya melalui setter.
            diskon, produkBaru.getharga, // Mengirimkan persentase diskon dan mengambil harga asli melalui getter getharga.
          );
        }

        katalog.add(produkBaru); // Menambahkan object produk susu steril ke dalam List katalog.
        break; // Menghentikan switch agar tidak melanjutkan ke case berikutnya.

      case 2: // Jika pengguna memilih angka 2, program membuat produk susu UHT.
        print('Nama Produk Susu UHT : '); // Meminta pengguna memasukkan nama produk UHT.
        String? namaProdukUHT = stdin.readLineSync() ?? ''; // Membaca dan menyimpan nama produk UHT.

        print('Harga Produk Susu UHT : '); // Meminta pengguna memasukkan harga produk UHT.
        double? hargaProdukUHT = double.parse(stdin.readLineSync() ?? '0'); // Membaca harga dan mengubahnya menjadi Double.

        print('Rasa Produk Susu UHT : '); // Meminta pengguna memasukkan rasa produk UHT.
        String? rasaProdukUHT = stdin.readLineSync() ?? ''; // Membaca dan menyimpan rasa produk UHT.

        var produkBaru = Produksusuuht( // Membuat object baru dari class Produksusuuht.
          id: nomor, // Mengirimkan ID produk dari variabel nomor.
          nama: namaProdukUHT, // Mengirimkan nama produk UHT.
          harga: hargaProdukUHT, // Mengirimkan harga produk UHT.
          rasa: rasaProdukUHT, // Mengirimkan rasa produk UHT.
        );

        katalog.add(produkBaru); // Menambahkan object produk UHT ke dalam List katalog.
        break; // Menghentikan switch setelah produk berhasil ditambahkan.

      default: // Dijalankan jika pengguna tidak memilih angka 1 atau 2.
        print('Menu tidak tersedia, silakan pilih menu yang tersedia.'); // Menampilkan pesan kesalahan pilihan.
    }

    nomor++; // Menambahkan nomor ID sebanyak 1 untuk persiapan produk berikutnya.
    print('Produk berhasil ditambahkan'); // Menampilkan pesan bahwa produk berhasil ditambahkan.
  }

  void lihatProduk() { // Membuat function untuk menampilkan semua produk yang tersimpan.
    print('==============================='); // Menampilkan garis pembatas.
    print('Daftar Produk'); // Menampilkan judul daftar produk.
    print('==============================='); // Menampilkan garis pembatas.

    if (katalog.isEmpty) { // Memeriksa apakah List katalog masih kosong.
      print('Belum ada produk yang ditambahkan.'); // Menampilkan pesan jika belum ada produk.
    } else { // Dijalankan jika katalog memiliki setidaknya satu produk.
      for (var produk in katalog) { // Melakukan perulangan untuk mengambil setiap object produk dari katalog.
        print('ID: ${produk.getid} | Nama: ${produk.getnama} | Harga: ${produk.getharga} | ${produk is Produksususteril ? 'Kemasan : ${produk.getkemasan}' : produk is Produksusuuht ? 'Rasa : ${produk.getrasa}' : ''}'); // Menampilkan ID, nama, harga, dan atribut khusus berdasarkan jenis object menggunakan getter dan nested ternary operator.
      }

      nomor++; // Menambahkan nomor ID setiap kali daftar produk dilihat (bagian ini sebenarnya tidak diperlukan).
    }
  }

  void hapusProduk() { // Membuat function untuk menghapus produk berdasarkan ID.
    print('==============================='); // Menampilkan garis pembatas.
    print('Hapus Produk'); // Menampilkan judul menu hapus produk.
    print('==============================='); // Menampilkan garis pembatas.

    if (katalog.isEmpty) { // Memeriksa apakah katalog kosong sebelum proses penghapusan.
      print('Belum ada produk yang ditambahkan.'); // Menampilkan pesan jika belum ada produk.
    } else { // Dijalankan jika katalog memiliki produk.
      print('Masukkan ID produk yang ingin dihapus: '); // Meminta pengguna memasukkan ID produk yang ingin dihapus.
      int? idProduk = int.parse(stdin.readLineSync() ?? '0'); // Membaca ID dari pengguna dan mengubahnya menjadi Integer.

      var indexProdukDihapus = katalog.indexWhere( // Mencari posisi index produk dalam List katalog.
        (produk) => produk.getid == idProduk, // Memeriksa setiap produk apakah ID-nya sama dengan ID yang dimasukkan pengguna.
      );

      if (indexProdukDihapus != -1) { // Memeriksa apakah produk ditemukan. Nilai -1 berarti data tidak ditemukan.
        katalog.removeAt(indexProdukDihapus); // Menghapus produk berdasarkan posisi index yang ditemukan.
        print('Produk berhasil dihapus.'); // Menampilkan pesan bahwa produk berhasil dihapus.
      } else { // Dijalankan jika produk dengan ID yang dimasukkan tidak ditemukan.
        print('Produk dengan ID tersebut tidak ditemukan.'); // Menampilkan pesan bahwa ID tidak ditemukan.
      }
    }
  }

  do { // Memulai perulangan do-while. Isi perulangan dijalankan minimal satu kali.
    menu(); // Memanggil function menu untuk menampilkan menu utama.

    int? pilih = int.parse(stdin.readLineSync() ?? '0'); // Membaca pilihan menu dari keyboard dan mengubahnya menjadi Integer.

    switch (pilih) { // Memeriksa pilihan menu yang dimasukkan pengguna.
      case 1: // Jika pengguna memilih angka 1.
        tambahProduk(); // Memanggil function untuk menambahkan produk.
        break; // Menghentikan switch.

      case 2: // Jika pengguna memilih angka 2.
        lihatProduk(); // Memanggil function untuk menampilkan seluruh produk.
        break; // Menghentikan switch.

      case 3: // Jika pengguna memilih angka 3.
        hapusProduk(); // Memanggil function untuk menghapus produk.
        break; // Menghentikan switch.

      case 4: // Jika pengguna memilih angka 4.
        print('Terima kasih telah menggunakan program ini.'); // Menampilkan pesan sebelum program ditutup.
        jalan = false; // Mengubah nilai jalan menjadi false agar perulangan berhenti.
        break; // Menghentikan switch.

      default: // Dijalankan jika pilihan tidak sesuai dengan menu yang tersedia.
        print('Menu tidak tersedia, silakan pilih menu yang tersedia.'); // Menampilkan pesan kesalahan.
    }
  } while (jalan == true); // Mengulang program selama variabel jalan masih bernilai true.
}
