import 'package:flutter/material.dart';

import '../services/forum_service.dart';
import '../tema.dart';
import 'beranda_tab.dart';
import 'daftar_thread_screen.dart';
import 'detail_thread_screen.dart';
import 'kategori_tab.dart';
import 'profil_screen.dart';

/// Halaman awal dengan navigasi bawah: Beranda, Kategori, Profil.
class DaftarSubforumScreen extends StatefulWidget {
  final ForumService service;

  const DaftarSubforumScreen({super.key, required this.service});

  @override
  State<DaftarSubforumScreen> createState() => _DaftarSubforumScreenState();
}

class _DaftarSubforumScreenState extends State<DaftarSubforumScreen> {
  static const _menu = [
    (ikon: Icons.home_outlined, label: 'Beranda'),
    (ikon: Icons.grid_view_outlined, label: 'Kategori'),
    (ikon: Icons.person_outline, label: 'Profil'),
  ];

  int _tab = 0;

  /// Membuka halaman, lalu menyegarkan data saat kembali.
  Future<void> _buka(Widget halaman) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(builder: (_) => halaman),
    );
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final service = widget.service;

    // Mode web jika lebar layar minimal 900, selain itu mode mobile.
    final web = MediaQuery.sizeOf(context).width >= 900;
    void pilih(int i) => setState(() => _tab = i);

    final isi = switch (_tab) {
      0 => BerandaTab(
          username: service.penggunaAktif.username,
          daftarSubforum: service.daftarSubforum,
          onBuka: (s, t) => _buka(
            DetailThreadScreen(service: service, subforum: s, thread: t),
          ),
        ),
      1 => KategoriTab(
          daftarSubforum: service.daftarSubforum,
          onBuka: (s) =>
              _buka(DaftarThreadScreen(service: service, subforum: s)),
        ),
      _ => ProfilScreen(service: service),
    };

    return Scaffold(
      // Tab Profil sudah punya AppBar sendiri.
      appBar: _tab == 2 ? null : AppBar(title: const Text('Kaskus Redesign')),
      // Sidebar mode HP (tombol garis tiga).
      drawer: web || _tab == 2
          ? null
          : NavigationDrawer(
              selectedIndex: _tab,
              indicatorColor: warnaAksen,
              onDestinationSelected: (i) {
                Navigator.of(context).pop();
                pilih(i);
              },
              children: [
                const Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    'KASKUS',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                for (final m in _menu)
                  NavigationDrawerDestination(
                    icon: Icon(m.ikon),
                    label: Text(m.label),
                  ),
              ],
            ),
      body: web
          ? Row(
              children: [
                NavigationRail(
                  selectedIndex: _tab,
                  onDestinationSelected: pilih,
                  extended: true,
                  backgroundColor: Colors.white,
                  leading: const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'KASKUS',
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                  ),
                  indicatorColor: warnaAksen,
                  destinations: [
                    for (final m in _menu)
                      NavigationRailDestination(
                        icon: Icon(m.ikon),
                        label: Text(m.label),
                      ),
                  ],
                ),
                Expanded(child: isi),
              ],
            )
          : isi,
      bottomNavigationBar: web
          ? null
          : NavigationBar(
              selectedIndex: _tab,
              onDestinationSelected: pilih,
              destinations: [
                for (final m in _menu)
                  NavigationDestination(icon: Icon(m.ikon), label: m.label),
              ],
            ),
    );
  }
}
