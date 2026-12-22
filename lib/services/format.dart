// ============================================================
// FILE: lib/services/format.dart
// ============================================================

/// Mengubah angka menjadi format rupiah, contoh 1500000 -> Rp1.500.000.
String formatRupiah(int angka) {
  final teks = angka.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < teks.length; i++) {
    final sisa = teks.length - i;
    buffer.write(teks[i]);
    if (sisa > 1 && sisa % 3 == 1) buffer.write('.');
  }
  return 'Rp$buffer';
}

/// Mengubah waktu menjadi teks, contoh 18/12/2026 09:30.
String formatWaktu(DateTime waktu) {
  String dua(int n) => n.toString().padLeft(2, '0');
  return '${dua(waktu.day)}/${dua(waktu.month)}/${waktu.year} '
      '${dua(waktu.hour)}:${dua(waktu.minute)}';
}
