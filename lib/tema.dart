// ============================================================
// FILE: lib/tema.dart
// ============================================================

import 'package:flutter/material.dart';

// Warna dikumpulkan di satu tempat supaya mudah diganti.
const Color warnaTinta = Color(0xFF14213D); // biru tua
const Color warnaAksen = Color(0xFFF2A900); // kuning
const Color warnaLatar = Color(0xFFF2F4F7); // abu kebiruan muda
const Color warnaGaris = Color(0xFFD9DEE7); // garis tipis

/// Tema umum aplikasi.
ThemeData buatTema() {
  return ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    colorSchemeSeed: warnaTinta,
    scaffoldBackgroundColor: warnaLatar,
    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: Colors.white,
      indicatorColor: warnaAksen,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: warnaAksen,
      foregroundColor: warnaTinta,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: warnaLatar,
      foregroundColor: warnaTinta,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: warnaTinta,
      ),
    ),
  );
}
