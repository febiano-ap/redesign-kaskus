// ============================================================
// FILE: lib/screens/daftar_subforum_screen.dart
// Kerangka Layout Utama Responsif (Desktop Left Sidebar + Mobile Drawer/BottomNav)
// ============================================================

import 'package:flutter/material.dart';

import '../services/forum_service.dart';
import '../services/interaksi_feed_service.dart';
import '../tema.dart';
import '../widgets/bottom_nav_kaskus.dart';
import '../widgets/halaman_menu_inti.dart';
import '../widgets/menu_navigasi.dart';
import '../widgets/sidebar_kaskus.dart';
import '../widgets/tombol_tema.dart';
import 'beranda_tab.dart';
import 'buat_thread_screen.dart';
import 'daftar_thread_screen.dart';
import 'detail_thread_screen.dart';
import 'kategori_tab.dart';
import 'profil_screen.dart';

/// Kerangka layout utama aplikasi Kaskus Redesign.
/// - Layar lebar (>= 900px): Left Sidebar tetap (7 menu inti + tombol "+ Buat Thread")
///   di sisi kiri + konten utama terpusat di kanan.
/// - Layar kecil (< 900px): AppBar + Drawer lengkap + Bottom Navigation Bar + FAB.
class DaftarSubforumScreen extends StatefulWidget {
  final ForumService service;

  const DaftarSubforumScreen({super.key, required this.service});

  @override
  State<DaftarSubforumScreen> createState() => _DaftarSubforumScreenState();
}

class _DaftarSubforumScreenState extends State<DaftarSubforumScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final InteraksiFeedService _interaksi = InteraksiFeedService();

  MenuUtama _menuAktif = MenuUtama.beranda;

  @override
  void dispose() {
    _interaksi.dispose();
    super.dispose();
  }

  late final List<InfoNotifikasi> _daftarNotifikasi = [
    InfoNotifikasi(
      id: 'n1',
      judul: 'Cendol masuk dari sitirahma',
      pesan: 'Postingan Agan di thread "Agan masih aktif nongkrong di forum mana selain Kaskus?" dapat +1 Cendol.',
      waktu: '10m lalu',
      ikon: Icons.thumb_up_outlined,
      warnaIkon: warnaCendol,
      belumDibaca: true,
    ),
    InfoNotifikasi(
      id: 'n2',
      judul: 'Quote baru di lapak FJB',
      pesan: 'bangrizky mengutip lapak Keyboard Mekanik 75% milik Agan di FJB.',
      waktu: '45m lalu',
      ikon: Icons.format_quote_outlined,
      warnaIkon: warnaTeksSekunderTerang,
      belumDibaca: true,
    ),
    InfoNotifikasi(
      id: 'n3',
      judul: 'Update HT & SFTH pilihan',
      pesan: 'Thread "[SFTH] Shift Malam di Gudang Tua Pinggiran Pantura" resmi masuk daftar HT.',
      waktu: '2j lalu',
      ikon: Icons.local_fire_department_outlined,
      warnaIkon: warnaOranyeKaskus,
      belumDibaca: false,
    ),
  ];

  int get _jumlahNotifBelumDibaca =>
      _daftarNotifikasi.where((n) => n.belumDibaca).length;

  /// Membuka halaman baru lalu menyegarkan tampilan saat kembali.
  Future<void> _buka(Widget halaman) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(builder: (_) => halaman),
    );
    if (mounted) setState(() {});
  }

  /// Membuka formulir Buat Thread dari tombol CTA di Sidebar / Drawer / FAB.
  Future<void> _buatThread() async {
    if (widget.service.daftarSubforum.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Belum ada komunitas/subforum tersedia.')),
      );
      return;
    }
    final berhasil = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        builder: (_) => BuatThreadScreen(service: widget.service),
      ),
    );
    if (!mounted) return;
    setState(() {
      if (berhasil == true) {
        _menuAktif = MenuUtama.beranda;
      }
    });
  }

  void _pilihMenu(MenuUtama menu) {
    setState(() => _menuAktif = menu);
  }

  Widget _bangunKonten(bool desktop) {
    final service = widget.service;

    return switch (_menuAktif) {
      MenuUtama.beranda => BerandaTab(
          username: service.penggunaAktif.username,
          daftarSubforum: service.daftarSubforum,
          interaksi: _interaksi,
          onBuka: (s, t) => _buka(
            DetailThreadScreen(service: service, subforum: s, thread: t),
          ),
        ),
      MenuUtama.hotThread => HotThreadTab(
          daftarSubforum: service.daftarSubforum,
          interaksi: _interaksi,
          onBuka: (s, t) => _buka(
            DetailThreadScreen(service: service, subforum: s, thread: t),
          ),
        ),
      MenuUtama.komunitas => KategoriTab(
          daftarSubforum: service.daftarSubforum,
          onBuka: (s) => _buka(
            DaftarThreadScreen(
              service: service,
              subforum: s,
              interaksi: _interaksi,
            ),
          ),
        ),
      MenuUtama.fjb => FjbTab(
          daftarSubforum: service.daftarSubforum,
          onBuka: (s, t) => _buka(
            DetailThreadScreen(service: service, subforum: s, thread: t),
          ),
        ),
      MenuUtama.tersimpan => ListenableBuilder(
          listenable: _interaksi,
          builder: (context, _) => TersimpanTab(
            daftarTersimpan:
                _interaksi.ambilThreadTersimpan(service.daftarSubforum),
            interaksi: _interaksi,
            onBuka: (s, t) => _buka(
              DetailThreadScreen(service: service, subforum: s, thread: t),
            ),
            onJelajahBeranda: () => _pilihMenu(MenuUtama.beranda),
          ),
        ),
      MenuUtama.notifikasi => NotifikasiTab(
          daftarNotifikasi: _daftarNotifikasi,
          onTandaiSemuaDibaca: () => setState(() {
            for (final n in _daftarNotifikasi) {
              n.belumDibaca = false;
            }
          }),
          onBukaNotifikasi: (item) => setState(() {
            item.belumDibaca = false;
          }),
        ),
      MenuUtama.profil => ProfilScreen(
          service: service,
          onPenggunaBerubah: () => setState(() {}),
          onBukaDrawer: desktop
              ? null
              : () => _scaffoldKey.currentState?.openDrawer(),
        ),
    };
  }

  Widget _tombolNotifCepat(BuildContext context) {
    final c = context.kaskus;
    final unread = _jumlahNotifBelumDibaca;
    return IconButton(
      tooltip: 'Notifikasi',
      onPressed: () => _pilihMenu(MenuUtama.notifikasi),
      icon: Badge(
        isLabelVisible: unread > 0,
        backgroundColor: warnaBata,
        label: Text('$unread'),
        child: Icon(
          _menuAktif == MenuUtama.notifikasi
              ? Icons.notifications_rounded
              : Icons.notifications_outlined,
          color: _menuAktif == MenuUtama.notifikasi ? c.primer : c.teksSekunder,
        ),
      ),
    );
  }

  Widget _headerDesktop(BuildContext context) {
    final c = context.kaskus;
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: c.permukaan,
        border: Border(bottom: BorderSide(color: c.garis)),
      ),
      child: Row(
        children: [
          Expanded(
            child: _menuAktif == MenuUtama.beranda
                ? logoKataKaskus(
                    ukuran: 19,
                    lite: true,
                    warnaLite: c.teksUtama,
                  )
                : Text(
                    _menuAktif.judulHalaman,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.2,
                      color: c.teksUtama,
                    ),
                  ),
          ),
          _tombolNotifCepat(context),
          const TombolModeTema(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final service = widget.service;
    final desktop = MediaQuery.sizeOf(context).width >= breakpointDesktop;
    final sedangProfil = _menuAktif == MenuUtama.profil;
    final konten = _bangunKonten(desktop);

    return Scaffold(
      key: _scaffoldKey,
      // Pada layar kecil, AppBar tampil kecuali tab Profil (yang punya AppBar sendiri).
      appBar: desktop || sedangProfil
          ? null
          : AppBar(
              title: _menuAktif == MenuUtama.beranda
                  ? logoKataKaskus(
                      ukuran: 19,
                      lite: true,
                      warnaLite: context.kaskus.teksUtama,
                    )
                  : Text(_menuAktif.judulHalaman),
              actions: [
                _tombolNotifCepat(context),
                const TombolModeTema(),
                const SizedBox(width: 4),
              ],
            ),
      // Drawer pada layar kecil berisi seluruh 7 menu inti + CTA "+ Buat Thread".
      drawer: desktop
          ? null
          : Drawer(
              width: 284,
              child: SidebarKaskus(
                menuAktif: _menuAktif,
                penggunaAktif: service.penggunaAktif,
                jumlahNotifikasiBelumDibaca: _jumlahNotifBelumDibaca,
                dalamDrawer: true,
                onPilihMenu: (menu) {
                  Navigator.of(context).pop();
                  _pilihMenu(menu);
                },
                onBuatThread: () {
                  Navigator.of(context).pop();
                  _buatThread();
                },
              ),
            ),
      body: desktop
          ? Row(
              children: [
                SidebarKaskus(
                  menuAktif: _menuAktif,
                  penggunaAktif: service.penggunaAktif,
                  jumlahNotifikasiBelumDibaca: _jumlahNotifBelumDibaca,
                  onPilihMenu: _pilihMenu,
                  onBuatThread: _buatThread,
                ),
                Expanded(
                  child: Column(
                    children: [
                      if (!sedangProfil) _headerDesktop(context),
                      Expanded(
                        child: sedangProfil
                            ? konten
                            : Align(
                                alignment: Alignment.topCenter,
                                child: ConstrainedBox(
                                  constraints:
                                      const BoxConstraints(maxWidth: 780),
                                  child: konten,
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
              ],
            )
          : konten,
      floatingActionButton: desktop || sedangProfil
          ? null
          : FloatingActionButton.extended(
              onPressed: _buatThread,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Buat Thread'),
            ),
      bottomNavigationBar: desktop
          ? null
          : BottomNavKaskus(
              menuAktif: _menuAktif,
              onPilihMenu: _pilihMenu,
            ),
    );
  }
}
