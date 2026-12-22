// ============================================================
// FILE: lib/models/balasan.dart
// ============================================================

import 'pengguna.dart';

/// Satu balasan di dalam thread.
class Balasan {
  final String id;

  /// Penulis balasan. Pengguna ada di luar Balasan (ASSOCIATION).
  final Pengguna penulis;

  final String isi;
  final DateTime waktu;

  /// Balasan lain yang dikutip (opsional).
  final Balasan? balasanDikutip;

  // ENCAPSULATION: jumlah cendol hanya berubah lewat beriCendol().
  int _jumlahCendol;

  Balasan({
    required this.id,
    required this.penulis,
    required this.isi,
    DateTime? waktu,
    this.balasanDikutip,
    int jumlahCendol = 0,
  }) : waktu = waktu ?? DateTime.now(),
       _jumlahCendol = jumlahCendol < 0 ? 0 : jumlahCendol;

  int get jumlahCendol => _jumlahCendol;

  /// Apakah balasan ini mengutip balasan lain.
  bool get mengutip => balasanDikutip != null;

  /// Memberi cendol: jumlah cendol balasan naik, reputasi penulis ikut naik.
  void beriCendol() {
    _jumlahCendol++;
    penulis.tambahCendol();
  }

  /// Ringkasan singkat untuk ditampilkan di daftar.
  String ringkasan([int maks = 60]) {
    final teks = isi.length <= maks ? isi : '${isi.substring(0, maks)}...';
    final kutipan = balasanDikutip;
    final info = kutipan == null
        ? ''
        : ' (mengutip ${kutipan.penulis.username})';
    return '${penulis.username}: $teks$info';
  }

  @override
  String toString() => 'Balasan($id oleh ${penulis.username})';
}
