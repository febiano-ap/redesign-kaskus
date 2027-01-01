// ============================================================
// FILE: lib/services/interaksi_feed_service.dart
// Pengelola status interaktif feed (Cendol, Bata, Bookmark, Diikuti)
// ============================================================

import 'package:flutter/foundation.dart';

import '../models/subforum.dart';
import '../models/thread.dart';

/// Status reaksi reputasi pengguna aktif terhadap sebuah thread.
enum StatusReputasi {
  netral,
  cendol,
  bata,
}

/// Mengelola interaksi feed secara real-time (Cendol, Bata, Bookmark,
/// dan daftar subforum yang diikuti) tanpa mengubah arsitektur model existing.
class InteraksiFeedService extends ChangeNotifier {
  final Map<String, StatusReputasi> _statusReputasi = {};
  final Map<String, int> _deltaCendol = {};
  final Map<String, int> _deltaBata = {};
  final Set<String> _tersimpanIds = {};
  final Set<String> _subforumDiikutiIds;

  InteraksiFeedService({Set<String>? subforumDiikutiAwal})
      : _subforumDiikutiIds = Set<String>.of(
          subforumDiikutiAwal ?? const {'obrolan', 'sfth', 'video'},
        );

  /// Status reputasi (netral / cendol / bata) untuk thread tertentu.
  StatusReputasi statusReputasi(String threadId) =>
      _statusReputasi[threadId] ?? StatusReputasi.netral;

  bool sudahCendol(String threadId) =>
      statusReputasi(threadId) == StatusReputasi.cendol;

  bool sudahBata(String threadId) =>
      statusReputasi(threadId) == StatusReputasi.bata;

  bool sudahDisimpan(String threadId) => _tersimpanIds.contains(threadId);

  bool mengikutiSubforum(String subforumId) =>
      _subforumDiikutiIds.contains(subforumId);

  Set<String> get daftarTersimpanIds => Set.unmodifiable(_tersimpanIds);

  /// Jumlah cendol awal dihitung dari total cendol balasan pada thread.
  int _cendolDasar(Thread thread) =>
      thread.balasan.fold<int>(0, (sum, b) => sum + b.jumlahCendol);

  /// Total Cendol real-time pada sebuah thread.
  int totalCendol(Thread thread) {
    final nilai = _cendolDasar(thread) + (_deltaCendol[thread.id] ?? 0);
    return nilai < 0 ? 0 : nilai;
  }

  /// Total Bata real-time pada sebuah thread.
  int totalBata(Thread thread) {
    final nilai = _deltaBata[thread.id] ?? 0;
    return nilai < 0 ? 0 : nilai;
  }

  /// Skor popularitas untuk mengurutkan Hot Thread.
  int skorHot(Thread thread) =>
      (totalCendol(thread) * 3) + thread.jumlahBalasan - totalBata(thread);

  /// Menentukan apakah thread layak menampilkan badge HT di Beranda.
  bool apakahHotThread(Thread thread) =>
      totalCendol(thread) >= 2 || thread.jumlahBalasan >= 2;

  /// Mengklik tombol Cendol: aktifkan/batalkan Cendol secara real-time.
  void toggleCendol(Thread thread) {
    final id = thread.id;
    final saatIni = statusReputasi(id);

    if (saatIni == StatusReputasi.cendol) {
      _statusReputasi[id] = StatusReputasi.netral;
      _deltaCendol[id] = (_deltaCendol[id] ?? 0) - 1;
      thread.penulis.kurangiBata();
    } else {
      if (saatIni == StatusReputasi.bata) {
        _deltaBata[id] = (_deltaBata[id] ?? 0) - 1;
      }
      _statusReputasi[id] = StatusReputasi.cendol;
      _deltaCendol[id] = (_deltaCendol[id] ?? 0) + 1;
      thread.penulis.tambahCendol();
    }
    notifyListeners();
  }

  /// Mengklik tombol Bata: aktifkan/batalkan Bata secara real-time.
  void toggleBata(Thread thread) {
    final id = thread.id;
    final saatIni = statusReputasi(id);

    if (saatIni == StatusReputasi.bata) {
      _statusReputasi[id] = StatusReputasi.netral;
      _deltaBata[id] = (_deltaBata[id] ?? 0) - 1;
      thread.penulis.tambahCendol();
    } else {
      if (saatIni == StatusReputasi.cendol) {
        _deltaCendol[id] = (_deltaCendol[id] ?? 0) - 1;
      }
      _statusReputasi[id] = StatusReputasi.bata;
      _deltaBata[id] = (_deltaBata[id] ?? 0) + 1;
      thread.penulis.kurangiBata();
    }
    notifyListeners();
  }

  /// Menyimpan atau menghapus thread dari daftar Bookmark (Tersimpan).
  bool toggleBookmark(Thread thread) {
    final tersimpan = _tersimpanIds.contains(thread.id);
    if (tersimpan) {
      _tersimpanIds.remove(thread.id);
    } else {
      _tersimpanIds.add(thread.id);
    }
    notifyListeners();
    return !tersimpan;
  }

  /// Mengambil daftar pasangan (subforum, thread) yang sedang di-bookmark.
  List<({Subforum subforum, Thread thread})> ambilThreadTersimpan(
    List<Subforum> daftarSubforum,
  ) {
    return [
      for (final s in daftarSubforum)
        for (final t in s.daftarThread)
          if (_tersimpanIds.contains(t.id)) (subforum: s, thread: t),
    ];
  }
}
