// Membuat mixin bernama Diskon.
// Mixin digunakan untuk menambahkan kemampuan atau fungsi
// ke class lain tanpa harus menggunakan inheritance biasa.
mixin Diskon {

  // Membuat variabel _hargadiskon dengan tipe double nullable.
  // Tanda _ berarti variabel ini bersifat private dalam library Dart.
  // Nilai awalnya adalah 0.
  double? _hargadiskon = 0;

  // Membuat fungsi hargaDiskon dengan dua parameter:
  // persen = besar diskon dalam persen.
  // harga = harga awal produk.
  // Fungsi ini mengembalikan nilai bertipe double.
  double hargaDiskon(int persen, double harga) {

    // Menghitung harga setelah dikurangi diskon.
    // Contoh: harga 100.000 dengan diskon 10%
    // 100.000 - (100.000 * 10 / 100) = 90.000
    var hargadiskon = harga - (harga * persen / 100);

    // Mengembalikan hasil perhitungan harga setelah diskon.
    return hargadiskon;
  }

  // Getter untuk mengambil nilai dari variabel _hargadiskon.
  // Dengan getter, nilai variabel private dapat diakses dari luar.
  get gethargadiskon => _hargadiskon;

  // Setter untuk mengubah nilai variabel _hargadiskon.
  // Nilai baru yang diberikan akan disimpan ke _hargadiskon.
  set sethargadiskon(hargadiskon) => _hargadiskon = hargadiskon;
}