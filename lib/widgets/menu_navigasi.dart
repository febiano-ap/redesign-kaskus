// ============================================================
// FILE: lib/widgets/menu_navigasi.dart
// Definisi 7 menu inti navigasi Kaskus sesuai PRD.md
// ============================================================

import 'package:flutter/material.dart';

/// 7 menu inti sidebar sesuai PRD.md.
enum MenuUtama {
  beranda(
    label: 'Beranda',
    labelSingkat: 'Beranda',
    judulHalaman: 'Beranda',
    ikon: Icons.home_outlined,
    ikonAktif: Icons.home_rounded,
  ),
  hotThread(
    label: 'Hot Thread',
    labelSingkat: 'HT',
    judulHalaman: 'Hot Thread',
    ikon: Icons.local_fire_department_outlined,
    ikonAktif: Icons.local_fire_department_rounded,
    lencana: 'HT',
  ),
  komunitas(
    label: 'Komunitas',
    labelSingkat: 'Komunitas',
    judulHalaman: 'Komunitas / Forum',
    ikon: Icons.groups_outlined,
    ikonAktif: Icons.groups_rounded,
  ),
  fjb(
    label: 'FJB',
    labelSingkat: 'FJB',
    judulHalaman: 'FJB (Jual Beli)',
    ikon: Icons.storefront_outlined,
    ikonAktif: Icons.storefront_rounded,
  ),
  tersimpan(
    label: 'Tersimpan',
    labelSingkat: 'Simpan',
    judulHalaman: 'Tersimpan',
    ikon: Icons.bookmark_border_rounded,
    ikonAktif: Icons.bookmark_rounded,
  ),
  notifikasi(
    label: 'Notifikasi',
    labelSingkat: 'Notif',
    judulHalaman: 'Notifikasi & Pesan',
    ikon: Icons.notifications_outlined,
    ikonAktif: Icons.notifications_rounded,
  ),
  profil(
    label: 'Profil',
    labelSingkat: 'Profil',
    judulHalaman: 'Profil & Pengaturan',
    ikon: Icons.person_outline_rounded,
    ikonAktif: Icons.person_rounded,
  );

  final String label;
  final String labelSingkat;
  final String judulHalaman;
  final IconData ikon;
  final IconData ikonAktif;
  final String? lencana;

  const MenuUtama({
    required this.label,
    required this.labelSingkat,
    required this.judulHalaman,
    required this.ikon,
    required this.ikonAktif,
    this.lencana,
  });

  /// 5 menu cepat untuk Bottom Navigation Bar di layar kecil.
  /// Seluruh 7 menu tetap tersedia lengkap di Drawer (mobile) dan Left Sidebar (desktop).
  static const List<MenuUtama> menuBawah = [
    MenuUtama.beranda,
    MenuUtama.hotThread,
    MenuUtama.komunitas,
    MenuUtama.fjb,
    MenuUtama.profil,
  ];
}
