// ============================================================
// FILE: lib/screens/daftar_subforum_screen.dart
// ============================================================

import 'package:flutter/material.dart';

import '../models/subforum.dart';
import '../services/forum_service.dart';
import '../tema.dart';
import '../widgets/avatar_pengguna.dart';
import '../widgets/lencana_peran.dart';
import 'daftar_thread_screen.dart';
import 'profil_screen.dart';

/// Halaman awal: daftar semua subforum.
class DaftarSubforumScreen extends StatefulWidget {
  final ForumService service;

  const DaftarSubforumScreen({super.key, required this.service});

  @override
  State<DaftarSubforumScreen> createState() => _DaftarSubforumScreenState();
}

class _DaftarSubforumScreenState extends State<DaftarSubforumScreen> {
  Future<void> _bukaProfil() async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => ProfilScreen(service: widget.service),
      ),
    );
    if (mounted) setState(() {});
  }

  Future<void> _bukaSubforum(Subforum subforum) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) =>
            DaftarThreadScreen(service: widget.service, subforum: subforum),
      ),
    );
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final aktif = widget.service.penggunaAktif;
    final daftar = widget.service.daftarSubforum;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kaskus Redesign'),
        actions: [
          IconButton(
            tooltip: 'Profil',
            icon: const Icon(Icons.account_circle_outlined),
            onPressed: _bukaProfil,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Row(
              children: [
                AvatarPengguna(pengguna: aktif),
                const SizedBox(width: 12),
                Expanded(child: Text('Masuk sebagai ${aktif.username}')),
                LencanaPeran(pengguna: aktif),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: daftar.length,
              itemBuilder: (context, i) {
                final s = daftar[i];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Material(
                    color: Colors.white,
                    clipBehavior: Clip.antiAlias,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: const BorderSide(color: warnaGaris),
                    ),
                    child: ListTile(
                      onTap: () => _bukaSubforum(s),
                      leading: const Icon(
                        Icons.forum_outlined,
                        color: warnaTinta,
                      ),
                      title: Text(
                        s.nama,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(s.deskripsi),
                      trailing: Text('${s.jumlahThread} thread'),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
