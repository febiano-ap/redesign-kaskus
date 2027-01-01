// ============================================================
// FILE: lib/main.dart
// ============================================================

import 'package:flutter/material.dart';

import 'screens/daftar_subforum_screen.dart';
import 'screens/login_screen.dart';
import 'services/forum_service.dart';
import 'tema.dart';

/// true = tampilan berbingkai HP, false = tampilan web penuh.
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
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: modeTema,
      builder: (context, temaAktif, _) {
        final isDark = temaAktif == ThemeMode.dark;
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Redesign Kaskus',
          theme: buatTemaTerang(),
          darkTheme: buatTemaGelap(),
          themeMode: temaAktif,
          builder: (context, child) => ValueListenableBuilder<bool>(
            valueListenable: modeHp,
            builder: (context, hp, _) {
              final layarLebar = MediaQuery.sizeOf(context).width >= 700;
              final warnaBackdrop = isDark
                  ? const Color(0xFF0A0E12)
                  : const Color(0xFFE2E8F0);
              return Stack(
                children: [
                  Positioned.fill(
                    child: hp && layarLebar
                        ? _BingkaiHp(
                            warnaLatarLuar: warnaBackdrop,
                            child: child!,
                          )
                        : child!,
                  ),
                  // Tombol ganti mode Web/HP di kanan bawah agar tidak menutupi Left Sidebar.
                  if (pakaiLogin && layarLebar)
                    Positioned(
                      right: 16,
                      bottom: 16,
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: isDark
                              ? warnaPermukaanSekunderGelap
                              : warnaTeksUtamaTerang,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          side: BorderSide(
                            color: isDark ? warnaGarisGelap : warnaGarisTerang,
                          ),
                        ),
                        onPressed: () => modeHp.value = !hp,
                        icon: Icon(
                          hp ? Icons.desktop_windows : Icons.phone_android,
                          size: 18,
                        ),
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
      },
    );
  }
}

/// Bingkai mirip HP di sekeliling aplikasi (layar 390 x 844).
class _BingkaiHp extends StatelessWidget {
  final Widget child;
  final Color warnaLatarLuar;

  const _BingkaiHp({required this.child, required this.warnaLatarLuar});

  @override
  Widget build(BuildContext context) {
    const layar = Size(390, 844);

    return ColoredBox(
      color: warnaLatarLuar,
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
              border: Border.all(color: const Color(0xFF2B3440), width: 1),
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
