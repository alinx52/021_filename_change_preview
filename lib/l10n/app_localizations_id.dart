// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Pratinjau Perubahan Nama File';

  @override
  String get appDescription =>
      'Pratinjau perubahan nama dan temukan hasil duplikat tanpa mengakses file.';

  @override
  String get languageMenuTooltip => 'Pilih bahasa';

  @override
  String get privacyPolicy => 'Kebijakan privasi';

  @override
  String get appearanceTooltip => 'Pilih tampilan';

  @override
  String get appearanceMaterial => 'Material';

  @override
  String get appearanceFlat => 'Datar';

  @override
  String get appearanceSoft => 'Lembut';

  @override
  String get purpose =>
      'Pratinjau perubahan tanpa mengakses atau mengganti nama file. Masukkan satu nama file di setiap baris yang tidak kosong.';

  @override
  String get currentFilenames => 'Nama file saat ini';

  @override
  String get filenamesHint => 'foto 1.jpg\nfoto 2.jpg';

  @override
  String get findText => 'Teks yang dicari';

  @override
  String get replaceWith => 'Ganti dengan';

  @override
  String get prefix => 'Awalan';

  @override
  String get suffix => 'Akhiran';

  @override
  String get stemOnly => 'Terapkan hanya pada nama tanpa ekstensi';

  @override
  String get previewChanges => 'Pratinjau perubahan';

  @override
  String get clearInput => 'Hapus masukan';

  @override
  String get previewResults => 'Hasil pratinjau';

  @override
  String changedCount(int count) {
    return 'Diubah: $count';
  }

  @override
  String unchangedCount(int count) {
    return 'Tidak diubah: $count';
  }

  @override
  String collisionsCount(int count) {
    return 'Duplikat: $count';
  }

  @override
  String rowNumber(int row) {
    return 'Baris $row';
  }

  @override
  String duplicateRows(String rows) {
    return 'Nama usulan sama pada baris $rows';
  }

  @override
  String get errorNoFilenames => 'Masukkan setidaknya satu nama file.';

  @override
  String get errorTooManyCharacters =>
      'Masukan tidak boleh melebihi 50.000 karakter.';

  @override
  String get errorTooManyFilenames => 'Masukkan maksimal 500 nama file.';

  @override
  String get errorNoRule => 'Tambahkan setidaknya satu aturan perubahan.';

  @override
  String get errorForbiddenCharacter =>
      'Nama dan aturan tidak boleh berisi karakter kontrol, /, atau \\.';

  @override
  String get errorEmptyProposedName =>
      'Suatu aturan menghasilkan nama file kosong.';

  @override
  String get errorProposedNameTooLong =>
      'Nama file usulan melebihi 255 karakter Unicode.';

  @override
  String get helpTooltip => 'Bantuan & Panduan';

  @override
  String get helpTitle => 'Panduan Pratinjau Pengubahan Nama File';

  @override
  String get helpProblemSolvedTitle => 'Masalah yang Diatasi';

  @override
  String get helpProblemSolvedContent =>
      'Menampilkan bagaimana daftar nama file akan terlihat setelah cari dan ganti, penambahan awalan dan akhiran, serta menandai nama usulan yang akan menjadi sama, tanpa membuka, mengganti nama, atau mengakses file apa pun.';

  @override
  String get helpHowToUseTitle => 'Cara Penggunaan';

  @override
  String get helpHowToUseContent =>
      '1. Ketik atau tempel nama di Nama file saat ini, satu per baris. Baris kosong diabaikan dan spasi di awal serta akhir dihapus.\n2. Isi seperlunya Teks yang dicari, Ganti dengan, Awalan, dan Akhiran. Pencarian membedakan huruf besar dan kecil; kosongkan untuk hanya menambahkan awalan atau akhiran.\n3. Saat Terapkan hanya pada nama tanpa ekstensi aktif, ekstensi setelah titik terakhir tidak berubah; matikan untuk mengubah seluruh nama.\n4. Ketuk Pratinjau perubahan. Hapus masukan mengosongkan semua kolom dan menghapus pratinjau.';

  @override
  String get helpReadingResultsTitle => 'Membaca Hasil';

  @override
  String get helpReadingResultsContent =>
      'Diubah, Tidak diubah, dan Duplikat merangkum daftar. Setiap baris menampilkan nomornya, nama asli, dan setelah panah, nama usulan. Aturan dijalankan dengan urutan ini: setiap kemunculan teks yang dicari diganti, lalu awalan ditambahkan, kemudian akhiran. Jika nama usulan persis sama, masing-masing ditandai dengan Nama usulan sama pada baris beserta nomor barisnya.';

  @override
  String get helpExampleTitle => 'Contoh';

  @override
  String get helpExampleContent =>
      'Nama file saat ini: photo 1.jpg, photo 2.jpg, photo 3.jpg\nTeks yang dicari: photo · Ganti dengan: trip · Akhiran: _web · Terapkan hanya pada nama tanpa ekstensi: aktif\ntrip 1_web.jpg\ntrip 2_web.jpg\ntrip 3_web.jpg\nDiubah: 3 · Tidak diubah: 0 · Duplikat: 0';

  @override
  String get helpLimitsTitle => 'Validasi & Batasan';

  @override
  String get helpLimitsContent =>
      'Masukkan 1 hingga 500 nama file dan tidak lebih dari 50.000 karakter, dan tetapkan setidaknya satu aturan: teks yang dicari yang berbeda dari Ganti dengan, awalan, atau akhiran. Nama dan aturan tidak boleh berisi karakter kontrol, /, atau \\. Aturan tidak boleh menghasilkan nama kosong atau nama lebih dari 255 karakter Unicode. Dalam mode nama tanpa ekstensi, titik yang menjadi karakter pertama atau terakhir tidak dianggap pemisah ekstensi. Duplikat adalah kecocokan persis yang membedakan huruf besar dan kecil; aplikasi tidak memeriksa aturan nama file sistem operasi mana pun. Setelah galat, pratinjau valid terakhir tetap ada di layar.';

  @override
  String get helpDataAndPrivacyTitle => 'Data Lokal & Iklan';

  @override
  String get helpDataAndPrivacyContent =>
      'Nama file, aturan, dan pratinjau terakhir hanya disimpan di perangkat ini dan dipulihkan saat Anda membuka aplikasi lagi; Hapus masukan akan menghapusnya. Aplikasi tidak pernah membaca, mengganti nama, atau menyimpan file, tidak membaca papan klip dengan sendirinya, dan tidak memerlukan izin penyimpanan atau akun; aplikasi ini sendiri tidak mengirim apa pun ke server. Pratinjau hanya keluar dari aplikasi saat Anda mengetuk Salin hasil, yang menaruh teksnya di papan klip, atau Bagikan hasil, yang menyerahkan teksnya, termasuk nama file, ke aplikasi yang Anda pilih di lembar berbagi sistem; aplikasi itulah yang kemudian menentukan ke mana teks tersebut dikirim.Pilihan bahasa dan tampilan Anda juga disimpan di perangkat ini. Spanduk AdMob standar di bagian bawah layar adalah satu-satunya bagian aplikasi yang menggunakan jaringan.';

  @override
  String get adPrivacyOptions => 'Opsi privasi iklan';

  @override
  String get adPrivacyError => 'Opsi privasi tidak tersedia. Coba lagi nanti.';

  @override
  String get copyResultTooltip => 'Salin hasil';

  @override
  String get shareResultTooltip => 'Bagikan hasil';

  @override
  String get resultCopied => 'Hasil disalin';

  @override
  String get tryExample => 'Coba contoh';
}
