// Mengimpor file diskon.dart agar class ini bisa menggunakan mixin Diskon.
import 'diskon.dart';

// Mengimpor file produk.dart agar class ini bisa mewarisi abstract class Produk.
import 'produk.dart';

// Membuat class Produksususteril.
// extends Produk berarti class ini mewarisi atribut dan fungsi dari class Produk.
// with Diskon berarti class ini menggunakan kemampuan tambahan dari mixin Diskon.
class Produksususteril extends Produk with Diskon {

  // Membuat variabel private untuk menyimpan jenis kemasan susu steril.
  // Tipe String? berarti nilainya boleh berupa teks atau null.
  String? _kemasan;

  // Constructor untuk membuat objek Produksususteril.
  // super.id, super.nama, dan super.harga meneruskan parameter
  // langsung ke constructor milik class Produk.
  // kemasan merupakan parameter khusus untuk class Produksususteril.
  Produksususteril({super.id, super.nama, super.harga, kemasan}) {

    // Mengisi variabel _kemasan dengan nilai dari parameter kemasan.
    _kemasan = kemasan;
  }

  // Getter untuk mengambil nilai variabel _kemasan.
  get getkemasan => _kemasan;

  // Setter untuk mengubah nilai variabel _kemasan.
  set setkemasan(kemasan) => _kemasan = kemasan;
}