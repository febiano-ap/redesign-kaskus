// ============================================================
// FILE: lib/screens/profil_screen.dart
// ============================================================

import 'package:flutter/material.dart';

import '../models/pengguna.dart';
import '../services/forum_service.dart';
import '../tema.dart';
import '../widgets/avatar_pengguna.dart';
import '../widgets/lencana_peran.dart';

/// Profil pengguna aktif, plus pilihan berpindah pengguna untuk demo peran.
class ProfilScreen extends StatefulWidget {
  final ForumService service;

  const ProfilScreen({super.key, required this.service});

  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  BoxDecoration _kotak() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: warnaGaris),
    );
  }

  Widget _kartuProfil(Pengguna p) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: _kotak(),
      child: Column(
        children: [
          AvatarPengguna(pengguna: p, radius: 32),
          const SizedBox(height: 8),
          Text(
            p.username,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(p.email),
          const SizedBox(height: 8),
          LencanaPeran(pengguna: p),
          const SizedBox(height: 8),
          Text('Reputasi: ${p.reputasi}'),
        ],
      ),
    );
  }

  Widget _infoPlus(MemberPlus p) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: _kotak(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Keistimewaan Member Plus',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text('Batas inbox: ${MemberPlus.batasInbox} pesan'),
          Text(
            'Sisa kuota cendol hari ini: ${p.sisaCendolHariIni} '
            'dari ${MemberPlus.kuotaCendolHarian}',
          ),
          Text('Jeda sundul: ${MemberPlus.jedaSundul.inHours} jam'),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () {
              p.resetKuotaHarian();
              setState(() {});
            },
            child: const Text('Reset kuota harian (demo)'),
          ),
        ],
      ),
    );
  }

  Widget _infoModerator(Moderator m) {
    final daftar = m.subforumDiampu.isEmpty
        ? '-'
        : m.subforumDiampu.join(', ');
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: _kotak(),
      child: Text('Subforum diampu: $daftar'),
    );
  }

  @override
  Widget build(BuildContext context) {
    final service = widget.service;
    final aktif = service.penggunaAktif;

    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _kartuProfil(aktif),
          const SizedBox(height: 12),
          if (aktif is MemberPlus) _infoPlus(aktif),
          if (aktif is Moderator) _infoModerator(aktif),
          const SizedBox(height: 24),
          const Text(
            'Ganti pengguna (untuk demo peran)',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          for (final p in service.daftarPengguna)
            ListTile(
              selected: p.id == aktif.id,
              leading: AvatarPengguna(pengguna: p, radius: 16),
              title: Text(p.username),
              subtitle: Text(p.labelPeran()),
              trailing: p.id == aktif.id
                  ? const Icon(Icons.check_circle)
                  : null,
              onTap: () {
                service.gantiPengguna(p);
                setState(() {});
              },
            ),
        ],
      ),
    );
  }
}
