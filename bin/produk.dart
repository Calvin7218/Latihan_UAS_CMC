// Membuat abstract class bernama Produk.
// Abstract class adalah class dasar yang tidak bisa dibuat objeknya secara langsung.
// Class lain dapat menggunakan class ini dengan cara extends.
abstract class Produk {

  // Membuat variabel private untuk menyimpan ID produk.
  // Tipe int? berarti nilainya boleh berupa angka atau null.
  int? _id;

  // Membuat variabel private untuk menyimpan nama produk.
  // Tipe String? berarti nilainya boleh berupa teks atau null.
  String? _nama;

  // Membuat variabel private untuk menyimpan harga produk.
  // Tipe double? berarti nilainya boleh berupa angka desimal atau null.
  double? _harga;

  // Constructor atau konstruktor dijalankan ketika objek dari class turunan dibuat.
  // Parameter menggunakan named parameter karena ditulis di dalam {}.
  // id, nama, berat, dan harga adalah nilai yang dapat dikirimkan.
  Produk({id, nama, berat, harga}) {

    // Mengisi variabel _id dengan nilai dari parameter id.
    _id = id;

    // Mengisi variabel _nama dengan nilai dari parameter nama.
    _nama = nama;

    // Mengisi variabel _harga dengan nilai dari parameter harga.
    _harga = harga;

    // Parameter berat diterima, tetapi belum digunakan dalam constructor.
  }

  // Getter untuk mengambil nilai variabel _nama.
  get getnama => _nama;

  // Getter untuk mengambil nilai variabel _id.
  get getid => _id;

  // Getter untuk mengambil nilai variabel _harga.
  get getharga => _harga;

  // Setter untuk mengubah nilai variabel _nama.
  set setnama(nama) => _nama = nama;

  // Setter untuk mengubah nilai variabel _id.
  set setid(id) => _id = id;

  // Setter untuk mengubah nilai variabel _harga.
  set setharga(harga) => _harga = harga;
}