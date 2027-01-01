// ============================================================
// FILE: lib/widgets/sidebar_kaskus.dart
// Left Sidebar responsif (Desktop fixed & Mobile Drawer)
// ============================================================

import 'package:flutter/material.dart';

import '../models/pengguna.dart';
import '../tema.dart';
import 'avatar_pengguna.dart';
import 'menu_navigasi.dart';
import 'tombol_tema.dart';

/// Sidebar navigasi utama: wordmark KASKUS, CTA "+ Buat Thread",
/// 7 menu inti, serta footer akun aktif + pengalih tema yang ringkas.
class SidebarKaskus extends StatelessWidget {
  final MenuUtama menuAktif;
  final ValueChanged<MenuUtama> onPilihMenu;
  final VoidCallback onBuatThread;
  final Pengguna penggunaAktif;
  final int jumlahNotifikasiBelumDibaca;
  final bool dalamDrawer;

  const SidebarKaskus({
    super.key,
    required this.menuAktif,
    required this.onPilihMenu,
    required this.onBuatThread,
    required this.penggunaAktif,
    this.jumlahNotifikasiBelumDibaca = 0,
    this.dalamDrawer = false,
  });

  Widget _headerBrand(BuildContext context) {
    final c = context.kaskus;
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 18, 10, 14),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                logoKataKaskus(ukuran: 22),
                Text(
                  'Komunitas Indonesia',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 11, color: c.teksSekunder),
                ),
              ],
            ),
          ),
          if (dalamDrawer)
            IconButton(
              tooltip: 'Tutup menu',
              onPressed: () => Navigator.of(context).pop(),
              icon: Icon(Icons.close_rounded, size: 20, color: c.teksSekunder),
            ),
        ],
      ),
    );
  }

  Widget _tombolBuatThread(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
      child: SizedBox(
        width: double.infinity,
        height: 42,
        child: FilledButton.icon(
          onPressed: onBuatThread,
          style: FilledButton.styleFrom(
            backgroundColor: warnaOranyeKaskus,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radiusKecil + 2),
            ),
            textStyle: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          icon: const Icon(Icons.add_rounded, size: 19),
          label: const Text(
            'Buat Thread',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }

  Widget _itemMenu(BuildContext context, MenuUtama menu) {
    final c = context.kaskus;
    final aktif = menu == menuAktif;
    final warnaLatarAktif = c.primer.withAlpha(context.modeGelap ? 32 : 16);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1.5),
      child: Material(
        color: aktif ? warnaLatarAktif : Colors.transparent,
        borderRadius: BorderRadius.circular(radiusKecil + 2),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => onPilihMenu(menu),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                Icon(
                  aktif ? menu.ikonAktif : menu.ikon,
                  size: 20,
                  color: aktif
                      ? c.primer
                      : (menu == MenuUtama.hotThread
                          ? warnaOranyeKaskus
                          : c.teksSekunder),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    menu.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: aktif ? FontWeight.w600 : FontWeight.w500,
                      color: aktif ? c.primer : c.teksUtama,
                    ),
                  ),
                ),
                if (menu.lencana != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 1.5,
                    ),
                    decoration: BoxDecoration(
                      color: warnaOranyeKaskus.withAlpha(
                        context.modeGelap ? 45 : 22,
                      ),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      menu.lencana!,
                      style: const TextStyle(
                        color: warnaOranyeKaskus,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                if (menu == MenuUtama.notifikasi &&
                    jumlahNotifikasiBelumDibaca > 0)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 1.5,
                    ),
                    decoration: BoxDecoration(
                      color: warnaBata,
                      borderRadius: BorderRadius.circular(radiusPil),
                    ),
                    child: Text(
                      jumlahNotifikasiBelumDibaca > 99
                          ? '99+'
                          : '$jumlahNotifikasiBelumDibaca',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _footerPengguna(BuildContext context) {
    final c = context.kaskus;
    return Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: c.garis)),
      ),
      padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              borderRadius: BorderRadius.circular(radiusKecil),
              onTap: () => onPilihMenu(MenuUtama.profil),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                child: Row(
                  children: [
                    AvatarPengguna(pengguna: penggunaAktif, radius: 16),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            penggunaAktif.username,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: c.teksUtama,
                            ),
                          ),
                          Text(
                            penggunaAktif.labelPeran(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              color: c.teksSekunder,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const TombolModeTema(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
    return Container(
      width: lebarSidebar,
      decoration: BoxDecoration(
        color: c.permukaan,
        border: dalamDrawer ? null : Border(right: BorderSide(color: c.garis)),
      ),
      child: SafeArea(
        right: false,
        child: Column(
          children: [
            _headerBrand(context),
            _tombolBuatThread(context),
            Divider(color: c.garis),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8),
                children: [
                  for (final menu in MenuUtama.values) _itemMenu(context, menu),
                ],
              ),
            ),
            _footerPengguna(context),
          ],
        ),
      ),
    );
  }
}
