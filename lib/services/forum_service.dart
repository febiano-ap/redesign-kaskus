// ============================================================
// FILE: lib/services/forum_service.dart
// ============================================================

import '../models/balasan.dart';
import '../models/pengguna.dart';
import '../models/subforum.dart';
import '../models/thread.dart';
import 'data_contoh.dart';

/// Pengelola data forum di memori.
/// Semua halaman memakai class ini, jadi nanti bisa diganti dengan versi
/// Firebase tanpa mengubah tampilan.
class ForumService {
  /// Kata sandi bawaan untuk akun contoh (demo).
  static const String sandiDemoDefault = '123456';

  /// Batas panjang username dan kata sandi saat mendaftar akun baru.
  static const int minimalPanjangUsername = 3;
  static const int maksimalPanjangUsername = 15;
  static const int minimalPanjangSandi = 6;
  static const int maksimalPanjangSandi = 15;

  final List<Pengguna> _daftarPengguna;
  final List<Subforum> _daftarSubforum;
  final Map<String, String> _kataSandi = {};
  Pengguna _penggunaAktif;
  int _urutanId = 100;

  ForumService({
    required List<Pengguna> pengguna,
    required List<Subforum> subforum,
    Pengguna? penggunaAktif,
  })  : assert(pengguna.isNotEmpty, 'minimal ada satu pengguna'),
        _daftarPengguna = List<Pengguna>.of(pengguna),
        _daftarSubforum = List<Subforum>.of(subforum),
        _penggunaAktif = penggunaAktif ?? pengguna.first;

  /// Layanan berisi data contoh.
  factory ForumService.contoh() {
    final data = DataContoh.buat();
    return ForumService(pengguna: data.pengguna, subforum: data.subforum);
  }

  List<Pengguna> get daftarPengguna => List.unmodifiable(_daftarPengguna);
  List<Subforum> get daftarSubforum => List.unmodifiable(_daftarSubforum);

  /// Pengguna yang sedang "masuk" di aplikasi.
  Pengguna get penggunaAktif => _penggunaAktif;

  /// Berpindah pengguna (dipakai untuk mendemokan perbedaan peran).
  void gantiPengguna(Pengguna pengguna) {
    if (!_daftarPengguna.contains(pengguna)) {
      throw ArgumentError('Pengguna tidak terdaftar');
    }
    _penggunaAktif = pengguna;
  }

  /// Mencoba login dengan username atau email beserta kata sandi.
  /// Mengembalikan null jika berhasil, atau pesan galat jika gagal.
  String? masuk(String identitas, String kataSandi) {
    final kunci = identitas.trim().toLowerCase();
    if (kunci.isEmpty || kataSandi.isEmpty) {
      return 'Username/email dan kata sandi wajib diisi.';
    }

    Pengguna? cocok;
    for (final p in _daftarPengguna) {
      if (p.username.toLowerCase() == kunci || p.email.toLowerCase() == kunci) {
        cocok = p;
        break;
      }
    }

    if (cocok == null) {
      return 'Akun tidak ditemukan. Silakan daftar terlebih dahulu.';
    }

    final sandiTersimpan = _kataSandi[cocok.id] ?? sandiDemoDefault;
    if (kataSandi != sandiTersimpan) {
      return 'Username/email atau kata sandi salah.';
    }

    _penggunaAktif = cocok;
    return null;
  }

  /// Mendaftarkan pengguna baru sebagai [Member] lalu langsung menjadikannya aktif.
  /// Mengembalikan null jika berhasil, atau pesan alasan jika gagal.
  String? daftarAkun({
    required String username,
    required String email,
    required String kataSandi,
  }) {
    final nama = username.trim();
    final surel = email.trim().toLowerCase();

    if (nama.length < minimalPanjangUsername) {
      return 'Username minimal $minimalPanjangUsername karakter.';
    }
    if (nama.length > maksimalPanjangUsername) {
      return 'Username maksimal $maksimalPanjangUsername karakter.';
    }
    if (nama.contains(' ')) {
      return 'Username tidak boleh mengandung spasi.';
    }
    if (!surel.contains('@') || !surel.contains('.')) {
      return 'Format email tidak valid.';
    }
    if (kataSandi.length < minimalPanjangSandi) {
      return 'Kata sandi minimal $minimalPanjangSandi karakter.';
    }
    if (kataSandi.length > maksimalPanjangSandi) {
      return 'Kata sandi maksimal $maksimalPanjangSandi karakter.';
    }

    final usernameAda = _daftarPengguna.any(
      (p) => p.username.toLowerCase() == nama.toLowerCase(),
    );
    if (usernameAda) {
      return 'Username "$nama" sudah digunakan.';
    }

    final emailAda = _daftarPengguna.any(
      (p) => p.email.toLowerCase() == surel,
    );
    if (emailAda) {
      return 'Email "$surel" sudah terdaftar.';
    }

    final penggunaBaru = Member(
      id: idBaru('u'),
      username: nama,
      email: surel,
      reputasiAwal: 0,
    );
    _daftarPengguna.add(penggunaBaru);
    _kataSandi[penggunaBaru.id] = kataSandi;
    _penggunaAktif = penggunaBaru;
    return null;
  }

  Subforum? cariSubforum(String id) {
    for (final s in _daftarSubforum) {
      if (s.id == id) return s;
    }
    return null;
  }

  /// Membuat id unik untuk objek baru, contoh t-100.
  String idBaru(String awalan) => '$awalan-${_urutanId++}';

  /// Menambah thread ke subforum. [isiAwal] menjadi balasan pertama.
  void tambahThread(Subforum subforum, Thread thread, {String? isiAwal}) {
    subforum.tambahThread(thread);
    final teks = (isiAwal ?? '').trim();
    if (teks.isNotEmpty) {
      thread.tambahBalasan(
        Balasan(id: idBaru('b'), penulis: thread.penulis, isi: teks),
      );
    }
  }

  /// Mengirim balasan sebagai pengguna aktif.
  /// Mengembalikan null jika isinya kosong.
  Balasan? kirimBalasan(Thread thread, String isi, {Balasan? dikutip}) {
    final teks = isi.trim();
    if (teks.isEmpty) return null;
    final balasan = Balasan(
      id: idBaru('b'),
      penulis: _penggunaAktif,
      isi: teks,
      balasanDikutip: dikutip,
    );
    thread.tambahBalasan(balasan);
    return balasan;
  }

  /// Memberi cendol ke sebuah balasan.
  /// Mengembalikan null jika berhasil, atau pesan alasan jika gagal.
  /// Catatan: kuota harian hanya diterapkan ke Member Plus (sesuai model).
  String? beriCendol(Balasan balasan) {
    final pemberi = _penggunaAktif;
    if (balasan.penulis.id == pemberi.id) {
      return 'Tidak bisa memberi cendol ke balasan sendiri.';
    }
    if (pemberi is MemberPlus && !pemberi.pakaiKuotaCendol()) {
      return 'Kuota cendol harian habis.';
    }
    balasan.beriCendol();
    return null;
  }

  /// Apakah tombol hapus perlu ditampilkan untuk pengguna aktif.
  bool bisaMencobaHapus(Thread thread) =>
      _penggunaAktif.bisaHapusThread() || thread.penulis.id == _penggunaAktif.id;

  /// Menghapus thread. Mengembalikan null jika berhasil, atau pesan jika gagal.
  String? hapusThread(Subforum subforum, Thread thread) {
    final berhasil = subforum.hapusThread(thread.id, _penggunaAktif);
    return berhasil ? null : 'Kamu tidak berwenang menghapus thread ini.';
  }
}
