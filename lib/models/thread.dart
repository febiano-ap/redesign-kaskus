// ============================================================
// FILE: lib/models/thread.dart
// ============================================================

import 'balasan.dart';
import 'pengguna.dart';

/// Kondisi barang untuk thread jual beli.
enum KondisiBarang {
  baru('Baru'),
  bekas('Bekas');

  final String label;
  const KondisiBarang(this.label);
}

/// Memotong teks panjang agar muat di ringkasan.
String _potong(String teks, int maks) =>
    teks.length <= maks ? teks : '${teks.substring(0, maks)}...';

/// Mengubah angka menjadi format rupiah, contoh 1500000 -> Rp1.500.000.
String _formatRupiah(int angka) {
  final teks = angka.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < teks.length; i++) {
    final sisa = teks.length - i;
    buffer.write(teks[i]);
    if (sisa > 1 && sisa % 3 == 1) buffer.write('.');
  }
  return 'Rp$buffer';
}

/// Kelas dasar semua jenis thread (ABSTRACTION).
abstract class Thread {
  final String id;
  final String judul;
  final Pengguna penulis;
  final String subforumId;
  final DateTime waktuBuat;

  // COMPOSITION: balasan dimiliki thread. Balasan ikut hilang jika thread
  // dihapus, dan hanya bisa ditambah lewat tambahBalasan().
  final List<Balasan> _balasan = [];

  Thread({
    required this.id,
    required this.judul,
    required this.penulis,
    required this.subforumId,
    DateTime? waktuBuat,
  }) : waktuBuat = waktuBuat ?? DateTime.now();

  /// Daftar balasan hanya bisa dibaca dari luar.
  List<Balasan> get balasan => List.unmodifiable(_balasan);

  int get jumlahBalasan => _balasan.length;

  Balasan? get balasanTerakhir => _balasan.isEmpty ? null : _balasan.last;

  void tambahBalasan(Balasan balasan) {
    _balasan.add(balasan);
  }

  bool hapusBalasan(String balasanId) {
    final jumlahSebelum = _balasan.length;
    _balasan.removeWhere((b) => b.id == balasanId);
    return _balasan.length < jumlahSebelum;
  }

  /// POLYMORPHISM: tiap jenis thread menampilkan ringkasan dengan caranya.
  String tampilkanRingkasan();

  /// Ringkasan tanpa judul, untuk kartu thread.
  String ringkasanSingkat();

  @override
  String toString() => 'Thread($id: $judul)';
}

/// Thread diskusi biasa.
class ThreadDiskusi extends Thread {
  final String topik;

  ThreadDiskusi({
    required super.id,
    required super.judul,
    required super.penulis,
    required super.subforumId,
    super.waktuBuat,
    required this.topik,
  });

  @override
  String ringkasanSingkat() => 'topik: $topik • ${penulis.username}';

  @override
  String tampilkanRingkasan() =>
      '[Diskusi] ${_potong(judul, 40)}, topik: $topik, '
      'oleh ${penulis.username}, $jumlahBalasan balasan';
}

/// Thread jual beli (mirip subforum FJB).
class ThreadJualBeli extends Thread {
  final int harga;
  final String lokasi;
  final KondisiBarang kondisi;

  ThreadJualBeli({
    required super.id,
    required super.judul,
    required super.penulis,
    required super.subforumId,
    super.waktuBuat,
    required this.harga,
    required this.lokasi,
    this.kondisi = KondisiBarang.baru,
  }) : assert(harga >= 0, 'harga tidak boleh negatif');

  @override
  String ringkasanSingkat() => 
      '${_formatRupiah(harga)} • $lokasi • ${kondisi.label}';

  @override
  String tampilkanRingkasan() =>
      '[Jual Beli] ${_potong(judul, 40)}, ${_formatRupiah(harga)}, '
      '$lokasi, ${kondisi.label}, oleh ${penulis.username}';
}

/// Thread berisi video.
class ThreadVideo extends Thread {
  final String urlVideo;
  final int durasiDetik;

  ThreadVideo({
    required super.id,
    required super.judul,
    required super.penulis,
    required super.subforumId,
    super.waktuBuat,
    required this.urlVideo,
    required this.durasiDetik,
  }) : assert(durasiDetik >= 0, 'durasi tidak boleh negatif');

  /// Durasi dalam format mm:ss.
  String get durasiTeks {
    final menit = (durasiDetik ~/ 60).toString().padLeft(2, '0');
    final detik = (durasiDetik % 60).toString().padLeft(2, '0');
    return '$menit:$detik';
  }

  @override
  String ringkasanSingkat() => '$durasiTeks • ${penulis.username}';

  @override
  String tampilkanRingkasan() =>
      '[Video] ${_potong(judul, 40)}, durasi $durasiTeks, '
      'oleh ${penulis.username}, $jumlahBalasan balasan';
}
