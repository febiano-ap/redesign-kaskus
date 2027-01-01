// ============================================================
// FILE: lib/widgets/tombol_tema.dart
// Komponen toggle Light / Dark Mode yang modular
// ============================================================

import 'package:flutter/material.dart';

import '../tema.dart';

/// Tombol ikon ringkas untuk beralih Light / Dark Mode (cocok di AppBar / header).
class TombolModeTema extends StatelessWidget {
  final Color? warnaIkon;

  const TombolModeTema({super.key, this.warnaIkon});

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: modeTema,
      builder: (context, temaAktif, _) {
        final gelap = temaAktif == ThemeMode.dark;
        return IconButton(
          tooltip: gelap ? 'Ubah ke Mode Terang' : 'Ubah ke Mode Gelap',
          onPressed: toggleModeTema,
          icon: AnimatedSwitcher(
            duration: const Duration(milliseconds: 220),
            transitionBuilder: (child, anim) =>
                ScaleTransition(scale: anim, child: child),
            child: Icon(
              gelap ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
              key: ValueKey(gelap),
              color: warnaIkon ?? (gelap ? warnaOranyeKaskus : c.teksSekunder),
            ),
          ),
        );
      },
    );
  }
}

/// Baris saklar (Switch) untuk beralih Light / Dark Mode (cocok di Sidebar & Profil).
class SaklarModeTema extends StatelessWidget {
  final bool ringkas;

  const SaklarModeTema({super.key, this.ringkas = false});

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: modeTema,
      builder: (context, temaAktif, _) {
        final gelap = temaAktif == ThemeMode.dark;
        return InkWell(
          borderRadius: BorderRadius.circular(radiusKartu),
          onTap: toggleModeTema,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: ringkas ? 10 : 14,
              vertical: ringkas ? 8 : 10,
            ),
            child: Row(
              children: [
                Icon(
                  gelap ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                  size: 20,
                  color: gelap ? warnaOranyeKaskus : c.primer,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Mode Gelap',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: ringkas ? 13 : 14,
                          fontWeight: FontWeight.w600,
                          color: c.teksUtama,
                        ),
                      ),
                      if (!ringkas)
                        Text(
                          gelap ? 'Tema gelap aktif' : 'Tema terang aktif',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            color: c.teksSekunder,
                          ),
                        ),
                    ],
                  ),
                ),
                Switch.adaptive(
                  value: gelap,
                  activeTrackColor: c.primer,
                  onChanged: gantiModeTema,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
