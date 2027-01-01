// ============================================================
// FILE: lib/widgets/bottom_nav_kaskus.dart
// Bottom Navigation Bar bersih & responsif untuk layar kecil (Mobile)
// ============================================================

import 'package:flutter/material.dart';

import '../tema.dart';
import 'menu_navigasi.dart';

/// Navigasi bawah mobile untuk 5 menu utama yang paling sering dipakai.
/// Menu lainnya (Tersimpan & Notifikasi) tetap dapat diakses lewat Drawer
/// dan header mobile tanpa konflik indeks aktif.
class BottomNavKaskus extends StatelessWidget {
  final MenuUtama menuAktif;
  final ValueChanged<MenuUtama> onPilihMenu;

  const BottomNavKaskus({
    super.key,
    required this.menuAktif,
    required this.onPilihMenu,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
    return Container(
      decoration: BoxDecoration(
        color: c.permukaan,
        border: Border(top: BorderSide(color: c.garis)),
      ),
      child: SafeArea(
        top: false,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 58),
          child: Row(
            children: [
              for (final menu in MenuUtama.menuBawah)
                Expanded(
                  child: _ItemBawah(
                    menu: menu,
                    aktif: menu == menuAktif,
                    onTap: () => onPilihMenu(menu),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ItemBawah extends StatelessWidget {
  final MenuUtama menu;
  final bool aktif;
  final VoidCallback onTap;

  const _ItemBawah({
    required this.menu,
    required this.aktif,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
    final warnaAktif =
        menu == MenuUtama.hotThread && aktif ? warnaOranyeKaskus : c.primer;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              aktif ? menu.ikonAktif : menu.ikon,
              size: 22,
              color: aktif ? warnaAktif : c.teksSekunder,
            ),
            const SizedBox(height: 3),
            Text(
              menu.labelSingkat,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: aktif ? FontWeight.w600 : FontWeight.w400,
                color: aktif ? warnaAktif : c.teksSekunder,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
