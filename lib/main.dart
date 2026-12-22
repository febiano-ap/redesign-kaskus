// ============================================================
// FILE: lib/main.dart
// ============================================================

import 'package:flutter/material.dart';

import 'screens/daftar_subforum_screen.dart';
import 'screens/login_screen.dart';
import 'services/forum_service.dart';
import 'tema.dart';

void main() {
  runApp(KaskusApp(service: ForumService.contoh(), pakaiLogin: true));
}

/// Aplikasi Redesign Kaskus. Layanan data diberikan dari luar
/// supaya mudah diganti saat pengujian.
class KaskusApp extends StatelessWidget {
  final ForumService service;
  final bool pakaiLogin;

  const KaskusApp({
    super.key,
    required this.service,
    this.pakaiLogin = false,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Redesign Kaskus',
      theme: buatTema(),
      // Semua halaman, dialog, dan bottom sheet dibatasi lebarnya di sini.
      builder: (context, child) => ColoredBox(
        color: warnaGaris,
        child: Center(child: SizedBox(width: 420, child: child)),
      ),
      home: pakaiLogin
          ? LoginScreen(service: service)
          : DaftarSubforumScreen(service: service),
    );
  }
}