import 'package:flutter/material.dart';
import 'models/aturan.dart';
import 'models/balasan.dart';
import 'models/pengguna.dart';
import 'models/subforum.dart';
import 'models/thread.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const RedesignKaskusApp());
}

class SeedDataKaskus {
  static final Pengguna penggunaAktif = Member(
    id: 'usr-01',
    username: 'febiano_ap',
    email: 'febiano@example.com',
  );

  static final List<Aturan> aturanUmum = [
    Aturan(
      nama: 'Etika Diskusi',
      deskripsi: 'Dilarang spam, SARA, dan tautan berbahaya.',
    ),
  ];

  // Referensi koleksi model (sesuaikan argumen konstruktor Subforum & ThreadDiskusi
  // jika di file models/ kamu memakai nama parameter berbeda).
  static final List<Balasan> balasanAwal = [
    Balasan(
      id: 'rep-01',
      penulis: penggunaAktif,
      isi: 'Struktur model sudah dipisah per file.',
    ),
  ];

  static final List<Subforum> daftarSubforum = [
    Subforum(
      id: 'sf-lounge',
      nama: 'The Lounge',
      deskripsi: 'Obrolan santai dan berita harian.',
      daftarAturan: aturanUmum,
      daftarModerator: const [],
      daftarThread: [
        ThreadDiskusi(
          id: 'thr-01',
          judul: 'Diskusi Redesign Kaskus UAS PBO',
          penulis: penggunaAktif,
          subforumId: 'sf-lounge',
          topik: 'Arsitektur OOP',
        ),
      ],
    ),
  ];
}

class RedesignKaskusApp extends StatefulWidget {
  const RedesignKaskusApp({super.key});

  @override
  State<RedesignKaskusApp> createState() => _RedesignKaskusAppState();
}

class _RedesignKaskusAppState extends State<RedesignKaskusApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Redesign Kaskus',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1A56DB)),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A56DB),
          brightness: Brightness.dark,
        ),
      ),
      home: HalamanUtama(
        penggunaAktif: SeedDataKaskus.penggunaAktif,
        daftarSubforum: SeedDataKaskus.daftarSubforum,
        jumlahBalasanAwal: SeedDataKaskus.balasanAwal.length,
        isDarkMode: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}

class HalamanUtama extends StatefulWidget {
  final Pengguna penggunaAktif;
  final List<Subforum> daftarSubforum;
  final int jumlahBalasanAwal;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const HalamanUtama({
    super.key,
    required this.penggunaAktif,
    required this.daftarSubforum,
    required this.jumlahBalasanAwal,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  int _indeksTab = 0;

  @override
Widget build(BuildContext context) {
  final List<Widget> halaman = [
    const Center(child: Text('Halaman Subforum (belum terhubung)')),
    Center(child: Text('Profil: ${widget.penggunaAktif.username}')),
  ];

    return Scaffold(
      body: IndexedStack(index: _indeksTab, children: halaman),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indeksTab,
        onDestinationSelected: (int i) => setState(() => _indeksTab = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.forum_outlined),
            selectedIcon: Icon(Icons.forum),
            label: 'Subforum',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
      persistentFooterButtons: [
        TextButton.icon(
          onPressed: widget.onToggleTheme,
          icon: Icon(
            widget.isDarkMode ? Icons.light_mode : Icons.dark_mode,
            size: 18,
          ),
          label: Text(widget.isDarkMode ? 'Light' : 'Dark'),
        ),
        Text(
          '${widget.daftarSubforum.length} subforum · ${widget.jumlahBalasanAwal} balasan',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}