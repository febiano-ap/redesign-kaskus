import 'package:flutter/material.dart';

import '../services/forum_service.dart';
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

    return Scaffold(
      // Tab Profil sudah punya AppBar sendiri.
      appBar: _tab == 2 ? null : AppBar(title: const Text('Kaskus Redesign')),
      body: switch (_tab) {
        0 => BerandaTab(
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
      },
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            label: 'Kategori',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
