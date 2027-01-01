// ============================================================
// FILE: lib/models/subforum.dart
// ============================================================

import 'aturan.dart';
import 'pengguna.dart';
import 'thread.dart';

/// Satu subforum (kategori) di dalam forum.
class Subforum {
  final String id;
  final String nama;
  final String deskripsi;

  // COMPOSITION: aturan dan thread dimiliki subforum. Keduanya dibuat untuk
  // subforum ini dan ikut hilang bila subforum dihapus.
  final List<Aturan> _daftarAturan;
  final List<Thread> _daftarThread;

  // AGGREGATION: moderator berdiri sendiri. Satu moderator bisa mengampu
  // banyak subforum dan tetap ada walau subforum ini dihapus.
  final List<Moderator> _daftarModerator;

  Subforum({
    required this.id,
    required this.nama,
    required this.deskripsi,
    List<Aturan> daftarAturan = const [],
    List<Moderator> daftarModerator = const [],
    List<Thread> daftarThread = const [],
  })  : _daftarAturan = List<Aturan>.of(daftarAturan),
        _daftarModerator = List<Moderator>.of(daftarModerator),
        _daftarThread = List<Thread>.of(daftarThread);

  // Getter hanya-baca supaya daftar tidak diubah dari luar class.
  List<Aturan> get daftarAturan => List.unmodifiable(_daftarAturan);
  List<Moderator> get daftarModerator => List.unmodifiable(_daftarModerator);
  List<Thread> get daftarThread => List.unmodifiable(_daftarThread);

  int get jumlahThread => _daftarThread.length;

  /// true jika ada aturan yang mewajibkan verifikasi.
  bool get adaAturanVerifikasi => _daftarAturan.any((a) => a.wajibVerifikasi);

  void tambahAturan(Aturan aturan) {
    _daftarAturan.add(aturan);
  }

  void tambahModerator(Moderator moderator) {
    final sudahAda = _daftarModerator.any((m) => m.id == moderator.id);
    if (sudahAda) return;
    _daftarModerator.add(moderator);
    moderator.ampuSubforum(id);
  }

  void hapusModerator(String moderatorId) {
    for (final m in _daftarModerator.where((m) => m.id == moderatorId)) {
      m.lepasSubforum(id);
    }
    _daftarModerator.removeWhere((m) => m.id == moderatorId);
  }

  /// Menambah thread. Thread harus memang milik subforum ini.
  void tambahThread(Thread thread) {
    if (thread.subforumId != id) {
      throw ArgumentError('Thread "${thread.judul}" bukan milik subforum $id');
    }
    if (cariThread(thread.id) != null) {
      throw ArgumentError('Thread dengan id ${thread.id} sudah ada');
    }
    _daftarThread.add(thread);
  }

  Thread? cariThread(String threadId) {
    for (final t in _daftarThread) {
      if (t.id == threadId) return t;
    }
    return null;
  }

  /// Daftar thread terbaru, diurutkan dari yang paling baru dibuat.
  List<Thread> threadTerbaru({int batas = 5}) {
    final urut = List<Thread>.of(_daftarThread)
      ..sort((a, b) => b.waktuBuat.compareTo(a.waktuBuat));
    return urut.take(batas).toList();
  }

  /// Menghapus thread jika [pelaku] berhak. Mengembalikan true jika berhasil.
  /// Hak dicek lewat bisaHapusThread() yang berbeda di tiap peran
  /// (POLYMORPHISM). Moderator hanya berwenang di subforum yang diampu.
  bool hapusThread(String threadId, Pengguna pelaku) {
    final thread = cariThread(threadId);
    if (thread == null) return false;

    final pemilik = thread.penulis.id == pelaku.id;
    final punyaHak = pelaku.bisaHapusThread();
    final dalamWewenang = pelaku is Moderator ? pelaku.mengampu(id) : punyaHak;

    if (!pemilik && !(punyaHak && dalamWewenang)) return false;
    _daftarThread.remove(thread);
    return true;
  }

  @override
  String toString() => 'Subforum($nama, $jumlahThread thread)';
}
