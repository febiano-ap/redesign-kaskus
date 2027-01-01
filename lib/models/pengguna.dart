// ============================================================
// FILE: lib/models/pengguna.dart
// ============================================================

/// Kelas dasar semua jenis pengguna (ABSTRACTION).
/// Tidak bisa dibuat langsung, hanya lewat turunannya.
abstract class Pengguna {
  final String id;
  final String username;
  final String email;

  // ENCAPSULATION: reputasi bersifat privat dan hanya berubah lewat
  // method tambahCendol() dan kurangiBata().
  int _reputasi;

  Pengguna({
    required this.id,
    required this.username,
    required this.email,
    int reputasiAwal = 0,
  }) : _reputasi = reputasiAwal < 0 ? 0 : reputasiAwal;

  /// Getter: reputasi hanya bisa dibaca dari luar class.
  int get reputasi => _reputasi;

  /// Menambah reputasi karena menerima cendol.
  void tambahCendol([int jumlah = 1]) {
    if (jumlah <= 0) {
      throw ArgumentError.value(jumlah, 'jumlah', 'harus lebih dari 0');
    }
    _reputasi += jumlah;
  }

  /// Mengurangi reputasi karena menerima bata (reputasi tidak di bawah 0).
  void kurangiBata([int jumlah = 1]) {
    if (jumlah <= 0) {
      throw ArgumentError.value(jumlah, 'jumlah', 'harus lebih dari 0');
    }
    _reputasi = (_reputasi - jumlah) < 0 ? 0 : _reputasi - jumlah;
  }

  // POLYMORPHISM: tiap turunan mengisi method ini dengan caranya sendiri.
  bool bisaHapusThread();
  String labelPeran();

  @override
  String toString() => '${labelPeran()}: $username (reputasi $_reputasi)';
}

/// Pengguna biasa. Tidak bisa menghapus thread orang lain.
class Member extends Pengguna {
  Member({
    required super.id,
    required super.username,
    required super.email,
    super.reputasiAwal = 0,
  });

  @override
  bool bisaHapusThread() => false;

  @override
  String labelPeran() => 'Member';
}

/// Member premium (INHERITANCE dari Member) dengan keistimewaan tambahan.
class MemberPlus extends Member {
  /// Batas pesan yang bisa disimpan di inbox.
  static const int batasInbox = 500;

  /// Jumlah pengguna yang boleh diberi cendol per hari.
  static const int kuotaCendolHarian = 3;

  /// Jeda minimal antara satu sundul dan sundul berikutnya.
  static const Duration jedaSundul = Duration(hours: 3);

  int _sisaCendolHariIni = kuotaCendolHarian;
  DateTime? _terakhirSundul;

  MemberPlus({
    required super.id,
    required super.username,
    required super.email,
    super.reputasiAwal = 0,
  });

  int get sisaCendolHariIni => _sisaCendolHariIni;

  bool bisaKirimCendol() => _sisaCendolHariIni > 0;

  /// Memakai satu kuota cendol. Mengembalikan false jika kuota sudah habis.
  bool pakaiKuotaCendol() {
    if (_sisaCendolHariIni <= 0) return false;
    _sisaCendolHariIni--;
    return true;
  }

  /// Mengirim cendol ke pengguna lain. Mengembalikan true jika berhasil.
  bool kirimCendol(Pengguna penerima) {
    if (penerima.id == id) return false; // tidak boleh ke diri sendiri
    if (!pakaiKuotaCendol()) return false; // kuota habis
    penerima.tambahCendol();
    return true;
  }

  /// Dipanggil sekali sehari untuk mengembalikan kuota cendol.
  void resetKuotaHarian() {
    _sisaCendolHariIni = kuotaCendolHarian;
  }

  /// Parameter [sekarang] dipakai supaya mudah diuji dengan waktu palsu.
  bool bisaSundul({DateTime? sekarang}) {
    final terakhir = _terakhirSundul;
    if (terakhir == null) return true;
    final waktu = sekarang ?? DateTime.now();
    return waktu.difference(terakhir) >= jedaSundul;
  }

  /// Menyundul thread. Mengembalikan false jika masih dalam jeda.
  bool sundul({DateTime? sekarang}) {
    if (!bisaSundul(sekarang: sekarang)) return false;
    _terakhirSundul = sekarang ?? DateTime.now();
    return true;
  }

  /// Sisa waktu tunggu sebelum bisa menyundul lagi.
  Duration sisaJedaSundul({DateTime? sekarang}) {
    final terakhir = _terakhirSundul;
    if (terakhir == null) return Duration.zero;
    final berlalu = (sekarang ?? DateTime.now()).difference(terakhir);
    final sisa = jedaSundul - berlalu;
    return sisa.isNegative ? Duration.zero : sisa;
  }

  @override
  String labelPeran() => 'Member Plus';
}

/// Pengelola subforum. Hanya berwenang di subforum yang diampu.
class Moderator extends Pengguna {
  // Hanya menyimpan id subforum agar tidak saling bergantung antar class.
  final List<String> _subforumDiampu;

  Moderator({
    required super.id,
    required super.username,
    required super.email,
    super.reputasiAwal = 0,
    List<String> subforumDiampu = const [],
  }) : _subforumDiampu = List<String>.of(subforumDiampu);

  List<String> get subforumDiampu => List.unmodifiable(_subforumDiampu);

  bool mengampu(String subforumId) => _subforumDiampu.contains(subforumId);

  void ampuSubforum(String subforumId) {
    if (!mengampu(subforumId)) _subforumDiampu.add(subforumId);
  }

  void lepasSubforum(String subforumId) {
    _subforumDiampu.remove(subforumId);
  }

  @override
  bool bisaHapusThread() => true;

  @override
  String labelPeran() => 'Moderator';
}

/// Pengelola seluruh forum.
class Admin extends Pengguna {
  Admin({
    required super.id,
    required super.username,
    required super.email,
    super.reputasiAwal = 0,
  });

  /// Mengangkat pengguna menjadi moderator di sebuah subforum.
  Moderator angkatModerator(Pengguna calon, String subforumId) {
    return Moderator(
      id: calon.id,
      username: calon.username,
      email: calon.email,
      reputasiAwal: calon.reputasi,
      subforumDiampu: [subforumId],
    );
  }

  @override
  bool bisaHapusThread() => true;

  @override
  String labelPeran() => 'Admin';
}
