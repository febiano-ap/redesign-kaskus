// ============================================================
// FILE: lib/tema.dart
// Design System Redesign Kaskus (Light & Dark Theme)
// ============================================================

import 'package:flutter/material.dart';

// --- Palet Warna Inti Kaskus (sesuai PRD.md) ---
const Color warnaBiruKaskus = Color(0xFF1998ED); // Primer: aksen utama & menu aktif
const Color warnaBiruKaskusGelap = Color(0xFF127CC4); // Variasi pressed/hover
const Color warnaOranyeKaskus = Color(0xFFFF6B00); // Sekunder: badge HT & tombol CTA
const Color warnaCendol = Color(0xFF22C55E); // Reputasi positif (Cendol)
const Color warnaBata = Color(0xFFEF4444); // Reputasi negatif (Bata)

// --- Palet Light Mode ---
const Color warnaLatarTerang = Color(0xFFF5F7FA);
const Color warnaPermukaanTerang = Color(0xFFFFFFFF);
const Color warnaPermukaanSekunderTerang = Color(0xFFF1F5F9);
const Color warnaGarisTerang = Color(0xFFE2E8F0);
const Color warnaTeksUtamaTerang = Color(0xFF0F172A);
const Color warnaTeksSekunderTerang = Color(0xFF64748B);

// --- Palet Dark Mode ---
const Color warnaLatarGelap = Color(0xFF0F1419);
const Color warnaPermukaanGelap = Color(0xFF161D24);
const Color warnaPermukaanSekunderGelap = Color(0xFF1E2730);
const Color warnaGarisGelap = Color(0xFF27313C);
const Color warnaTeksUtamaGelap = Color(0xFFF1F5F9);
const Color warnaTeksSekunderGelap = Color(0xFF94A3B8);

// --- Alias lama agar komponen existing tetap kompatibel ---
const Color warnaTinta = warnaBiruKaskus;
const Color warnaAksen = warnaOranyeKaskus;
const Color warnaLatar = warnaLatarTerang;
const Color warnaGaris = warnaGarisTerang;

// --- Konstanta Bentuk & Tata Letak ---
const double radiusKartu = 12.0;
const double radiusKecil = 8.0;
const double radiusPil = 999.0;
const double breakpointDesktop = 900.0;
const double lebarSidebar = 248.0;

/// Pengatur global Light / Dark Mode aplikasi.
final ValueNotifier<ThemeMode> modeTema = ValueNotifier<ThemeMode>(ThemeMode.light);

/// Mengubah mode tema secara eksplisit.
void gantiModeTema(bool gelap) {
  modeTema.value = gelap ? ThemeMode.dark : ThemeMode.light;
}

/// Membalik Light Mode <-> Dark Mode.
void toggleModeTema() {
  modeTema.value =
      modeTema.value == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
}

/// Token warna semantik Kaskus yang otomatis mengikuti Light / Dark Theme.
@immutable
class KaskusColors extends ThemeExtension<KaskusColors> {
  final Color primer;
  final Color sekunder;
  final Color cendol;
  final Color bata;
  final Color latar;
  final Color permukaan;
  final Color permukaanSekunder;
  final Color garis;
  final Color teksUtama;
  final Color teksSekunder;
  final Color bayangan;

  const KaskusColors({
    required this.primer,
    required this.sekunder,
    required this.cendol,
    required this.bata,
    required this.latar,
    required this.permukaan,
    required this.permukaanSekunder,
    required this.garis,
    required this.teksUtama,
    required this.teksSekunder,
    required this.bayangan,
  });

  static const KaskusColors terang = KaskusColors(
    primer: warnaBiruKaskus,
    sekunder: warnaOranyeKaskus,
    cendol: warnaCendol,
    bata: warnaBata,
    latar: warnaLatarTerang,
    permukaan: warnaPermukaanTerang,
    permukaanSekunder: warnaPermukaanSekunderTerang,
    garis: warnaGarisTerang,
    teksUtama: warnaTeksUtamaTerang,
    teksSekunder: warnaTeksSekunderTerang,
    bayangan: Color(0x0A111827),
  );

  static const KaskusColors gelap = KaskusColors(
    primer: warnaBiruKaskus,
    sekunder: warnaOranyeKaskus,
    cendol: warnaCendol,
    bata: warnaBata,
    latar: warnaLatarGelap,
    permukaan: warnaPermukaanGelap,
    permukaanSekunder: warnaPermukaanSekunderGelap,
    garis: warnaGarisGelap,
    teksUtama: warnaTeksUtamaGelap,
    teksSekunder: warnaTeksSekunderGelap,
    bayangan: Color(0x26000000),
  );

  @override
  KaskusColors copyWith({
    Color? primer,
    Color? sekunder,
    Color? cendol,
    Color? bata,
    Color? latar,
    Color? permukaan,
    Color? permukaanSekunder,
    Color? garis,
    Color? teksUtama,
    Color? teksSekunder,
    Color? bayangan,
  }) {
    return KaskusColors(
      primer: primer ?? this.primer,
      sekunder: sekunder ?? this.sekunder,
      cendol: cendol ?? this.cendol,
      bata: bata ?? this.bata,
      latar: latar ?? this.latar,
      permukaan: permukaan ?? this.permukaan,
      permukaanSekunder: permukaanSekunder ?? this.permukaanSekunder,
      garis: garis ?? this.garis,
      teksUtama: teksUtama ?? this.teksUtama,
      teksSekunder: teksSekunder ?? this.teksSekunder,
      bayangan: bayangan ?? this.bayangan,
    );
  }

  @override
  KaskusColors lerp(covariant ThemeExtension<KaskusColors>? other, double t) {
    if (other is! KaskusColors) return this;
    return KaskusColors(
      primer: Color.lerp(primer, other.primer, t) ?? primer,
      sekunder: Color.lerp(sekunder, other.sekunder, t) ?? sekunder,
      cendol: Color.lerp(cendol, other.cendol, t) ?? cendol,
      bata: Color.lerp(bata, other.bata, t) ?? bata,
      latar: Color.lerp(latar, other.latar, t) ?? latar,
      permukaan: Color.lerp(permukaan, other.permukaan, t) ?? permukaan,
      permukaanSekunder:
          Color.lerp(permukaanSekunder, other.permukaanSekunder, t) ??
              permukaanSekunder,
      garis: Color.lerp(garis, other.garis, t) ?? garis,
      teksUtama: Color.lerp(teksUtama, other.teksUtama, t) ?? teksUtama,
      teksSekunder:
          Color.lerp(teksSekunder, other.teksSekunder, t) ?? teksSekunder,
      bayangan: Color.lerp(bayangan, other.bayangan, t) ?? bayangan,
    );
  }
}

/// Akses singkat token warna Kaskus dari BuildContext.
extension KaskusThemeContext on BuildContext {
  KaskusColors get kaskus {
    final ext = Theme.of(this).extension<KaskusColors>();
    if (ext != null) return ext;
    return Theme.of(this).brightness == Brightness.dark
        ? KaskusColors.gelap
        : KaskusColors.terang;
  }

  bool get modeGelap => Theme.of(this).brightness == Brightness.dark;
}

/// Dekorasi kartu flat modern: sudut 12px dengan border tipis 1px tanpa shadow tebal.
BoxDecoration dekorasiKartu(
  BuildContext context, {
  double radius = radiusKartu,
  bool pakaiBayangan = false,
}) {
  final c = context.kaskus;
  return BoxDecoration(
    color: c.permukaan,
    borderRadius: BorderRadius.circular(radius),
    border: Border.all(color: c.garis, width: 1),
  );
}

/// Wordmark khas KASKUS dua warna (Biru + Oranye) tanpa ikon generik.
Widget logoKataKaskus({
  double ukuran = 20,
  bool lite = false,
  Color? warnaLite,
}) {
  return Text.rich(
    TextSpan(
      children: [
        TextSpan(
          text: 'KAS',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: ukuran,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.4,
            color: warnaBiruKaskus,
          ),
        ),
        TextSpan(
          text: 'KUS',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: ukuran,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.4,
            color: warnaOranyeKaskus,
          ),
        ),
        if (lite)
          TextSpan(
            text: ' LITE',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: ukuran * 0.78,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.8,
              color: warnaLite ?? warnaTeksSekunderTerang,
            ),
          ),
      ],
    ),
  );
}

ThemeData _bangunTema({
  required Brightness brightness,
  required KaskusColors warna,
}) {
  final isDark = brightness == Brightness.dark;
  final skema = ColorScheme.fromSeed(
    seedColor: warna.primer,
    brightness: brightness,
  ).copyWith(
    primary: warna.primer,
    onPrimary: Colors.white,
    secondary: warna.sekunder,
    onSecondary: Colors.white,
    error: warna.bata,
    onError: Colors.white,
    surface: warna.permukaan,
    onSurface: warna.teksUtama,
    surfaceContainerHighest: warna.permukaanSekunder,
    outline: warna.garis,
    outlineVariant: warna.garis,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    fontFamily: 'Poppins',
    colorScheme: skema,
    scaffoldBackgroundColor: warna.latar,
    dividerColor: warna.garis,
    extensions: [warna],
    appBarTheme: AppBarTheme(
      backgroundColor: warna.permukaan,
      foregroundColor: warna.teksUtama,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 17,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        color: warna.teksUtama,
      ),
      shape: Border(bottom: BorderSide(color: warna.garis)),
    ),
    cardTheme: CardThemeData(
      color: warna.permukaan,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radiusKartu),
        side: BorderSide(color: warna.garis),
      ),
    ),
    drawerTheme: DrawerThemeData(
      backgroundColor: warna.permukaan,
      surfaceTintColor: Colors.transparent,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: warna.permukaan,
      surfaceTintColor: Colors.transparent,
      indicatorColor: warna.primer.withAlpha(isDark ? 36 : 20),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        final aktif = states.contains(WidgetState.selected);
        return TextStyle(
          fontFamily: 'Poppins',
          fontSize: 11,
          fontWeight: aktif ? FontWeight.w600 : FontWeight.w400,
          color: aktif ? warna.primer : warna.teksSekunder,
        );
      }),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        final aktif = states.contains(WidgetState.selected);
        return IconThemeData(
          color: aktif ? warna.primer : warna.teksSekunder,
          size: 22,
        );
      }),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: warna.sekunder,
      foregroundColor: Colors.white,
      elevation: 0,
      focusElevation: 0,
      hoverElevation: 0,
      highlightElevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radiusKartu),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: warna.primer,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusKecil + 2),
        ),
        textStyle: const TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: warna.teksUtama,
        side: BorderSide(color: warna.garis),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusKecil + 2),
        ),
        textStyle: const TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: warna.permukaan,
      hintStyle: TextStyle(color: warna.teksSekunder, fontSize: 13.5),
      labelStyle: TextStyle(color: warna.teksSekunder, fontSize: 13.5),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusKecil + 2),
        borderSide: BorderSide(color: warna.garis),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusKecil + 2),
        borderSide: BorderSide(color: warna.garis),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusKecil + 2),
        borderSide: BorderSide(color: warna.primer, width: 1.5),
      ),
    ),
    dividerTheme: DividerThemeData(
      color: warna.garis,
      thickness: 1,
      space: 1,
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radiusKecil + 2),
      ),
    ),
  );
}

/// Tema terang (Light Mode) standar Kaskus.
ThemeData buatTemaTerang() => _bangunTema(
      brightness: Brightness.light,
      warna: KaskusColors.terang,
    );

/// Tema gelap (Dark Mode) standar Kaskus.
ThemeData buatTemaGelap() => _bangunTema(
      brightness: Brightness.dark,
      warna: KaskusColors.gelap,
    );

/// Alias tema default (Light Mode) untuk menjaga kompatibilitas.
ThemeData buatTema() => buatTemaTerang();
