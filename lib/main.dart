// ============================================================
// FILE: lib/main.dart
// ============================================================

import 'package:flutter/material.dart';

import 'screens/daftar_subforum_screen.dart';
import 'screens/login_screen.dart';
import 'services/forum_service.dart';
import 'tema.dart';

/// true = tampilan berbingkai HP, false = tampilan web.
final ValueNotifier<bool> modeHp = ValueNotifier<bool>(false);

void main() {
  runApp(KaskusApp(service: ForumService.contoh(), pakaiLogin: true));
}

/// Aplikasi Redesign Kaskus. Layanan data diberikan dari luar
/// supaya mudah diganti saat pengujian.
class KaskusApp extends StatelessWidget {
  final ForumService service;

  final bool pakaiLogin;

  const KaskusApp({super.key, required this.service, this.pakaiLogin = false});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Redesign Kaskus',
      theme: buatTema(),
      builder: (context, child) => ValueListenableBuilder<bool>(
        valueListenable: modeHp,
        builder: (context, hp, _) {
          final layarLebar = MediaQuery.sizeOf(context).width >= 700;
          return Stack(
            children: [
              Positioned.fill(
                child: hp && layarLebar
                    ? _BingkaiHp(child: child!)
                    : ColoredBox(
                        color: warnaGaris,
                        child: Center(
                          child: SizedBox(width: 1000, child: child),
                        ),
                      ),
              ),
              // Tombol ganti mode, tidak tampil di HP asli dan saat tes.
              if (pakaiLogin && layarLebar)
                Positioned(
                  left: 16,
                  bottom: 16,
                  child: FilledButton.icon(
                    onPressed: () => modeHp.value = !hp,
                    icon: Icon(hp ? Icons.desktop_windows : Icons.phone_android),
                    label: Text(hp ? 'Mode Web' : 'Mode HP'),
                  ),
                ),
            ],
          );
        },
      ),
      home: pakaiLogin
          ? LoginScreen(service: service)
          : DaftarSubforumScreen(service: service),
    );
  }
}

/// Bingkai mirip HP di sekeliling aplikasi (layar 390 x 844).
class _BingkaiHp extends StatelessWidget {
  final Widget child;

  const _BingkaiHp({required this.child});

  @override
  Widget build(BuildContext context) {
    const layar = Size(390, 844);

    return ColoredBox(
      color: warnaGaris,
      child: Center(
        // Otomatis mengecil kalau jendela browser pendek.
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(52),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(40),
              child: SizedBox.fromSize(
                size: layar,
                child: Stack(
                  children: [
                    // Aplikasi menganggap ukuran layarnya sebesar HP.
                    MediaQuery(
                      data: MediaQuery.of(context).copyWith(
                        size: layar,
                        padding: const EdgeInsets.only(top: 36),
                      ),
                      child: child,
                    ),
                    Align(
                      alignment: Alignment.topCenter,
                      child: Container(
                        width: 110,
                        height: 28,
                        margin: const EdgeInsets.only(top: 8),
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
