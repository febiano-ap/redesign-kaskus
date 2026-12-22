// ============================================================
// FILE: lib/models/aturan.dart
// ============================================================

/// Aturan yang berlaku di sebuah subforum.
/// Aturan dibuat oleh moderator dan bisa berbeda untuk tiap subforum.
class Aturan {
  final String nama;
  final String deskripsi;

  /// true jika pengguna harus terverifikasi untuk mengikuti aturan ini
  /// (misalnya aturan khusus penjual di subforum jual beli).
  final bool wajibVerifikasi;

  const Aturan({
    required this.nama,
    required this.deskripsi,
    this.wajibVerifikasi = false,
  });

  /// Membuat salinan aturan dengan sebagian nilai diganti.
  Aturan salinDengan({
    String? nama,
    String? deskripsi,
    bool? wajibVerifikasi,
  }) {
    return Aturan(
      nama: nama ?? this.nama,
      deskripsi: deskripsi ?? this.deskripsi,
      wajibVerifikasi: wajibVerifikasi ?? this.wajibVerifikasi,
    );
  }

  @override
  String toString() =>
      'Aturan($nama${wajibVerifikasi ? ', wajib verifikasi' : ''})';
}
