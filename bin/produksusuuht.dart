// Mengimpor file produk.dart agar class ini bisa menggunakan class Produk.
import 'produk.dart';

// Membuat class Produksusuuht.
// extends Produk berarti class ini mewarisi atribut dan fungsi dari class Produk.
class Produksusuuht extends Produk {

  // Membuat variabel private untuk menyimpan rasa susu UHT.
  // Tipe String? berarti nilainya boleh berupa teks atau null.
  String? _rasa;

  // Constructor untuk membuat objek Produksusuuht.
  // super.id, super.nama, dan super.harga digunakan untuk
  // meneruskan nilai ke constructor class induk, yaitu Produk.
  // rasa merupakan parameter tambahan khusus untuk class Produksusuuht.
  Produksusuuht({super.id, super.nama, super.harga, rasa}) {

    // Mengisi variabel _rasa dengan nilai dari parameter rasa.
    _rasa = rasa;
  }

  // Getter untuk mengambil nilai variabel _rasa.
  get getrasa => _rasa;

  // Setter untuk mengubah nilai variabel _rasa.
  set setrasa(rasa) => _rasa = rasa;
}