// ============================================================
// FILE: lib/screens/profil_screen.dart
// ============================================================

import 'package:flutter/material.dart';

import '../models/pengguna.dart';
import '../services/forum_service.dart';
import '../tema.dart';
import '../widgets/avatar_pengguna.dart';
import '../widgets/lencana_peran.dart';
import '../widgets/tombol_tema.dart';
import 'login_screen.dart';

/// Profil pengguna aktif, pengaturan Dark Mode, plus pilihan berpindah pengguna untuk demo peran.
class ProfilScreen extends StatefulWidget {
  final ForumService service;
  final VoidCallback? onPenggunaBerubah;
  final VoidCallback? onBukaDrawer;

  const ProfilScreen({
    super.key,
    required this.service,
    this.onPenggunaBerubah,
    this.onBukaDrawer,
  });

  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  Future<void> _pilihPengguna() async {
    final service = widget.service;
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheet) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            const ListTile(title: Text('Ganti pengguna (untuk demo peran)')),
            for (final p in service.daftarPengguna)
              ListTile(
                selected: p.id == service.penggunaAktif.id,
                leading: AvatarPengguna(pengguna: p, radius: 16),
                title: Text(p.username),
                subtitle: Text(p.labelPeran()),
                trailing: p.id == service.penggunaAktif.id
                    ? const Icon(Icons.check_circle, color: warnaBiruKaskus)
                    : null,
                onTap: () {
                  service.gantiPengguna(p);
                  Navigator.of(sheet).pop();
                },
              ),
          ],
        ),
      ),
    );
    if (mounted) {
      setState(() {});
      widget.onPenggunaBerubah?.call();
    }
  }

  Widget _kartuProfil(BuildContext context, Pengguna p) {
    final c = context.kaskus;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: dekorasiKartu(context),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AvatarPengguna(pengguna: p, radius: 30),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      p.username,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: c.teksUtama,
                      ),
                    ),
                    LencanaPeran(pengguna: p),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  p.email,
                  style: TextStyle(fontSize: 13, color: c.teksSekunder),
                ),
                const SizedBox(height: 6),
                Text(
                  'Reputasi: ${p.reputasi}',
                  style: TextStyle(
                    color: c.cendol,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoPlus(BuildContext context, MemberPlus p) {
    final c = context.kaskus;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: dekorasiKartu(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Keistimewaan Member Plus',
            style: TextStyle(fontWeight: FontWeight.w600, color: c.teksUtama),
          ),
          const SizedBox(height: 8),
          Text(
            'Batas inbox: ${MemberPlus.batasInbox} pesan',
            style: TextStyle(fontSize: 13, color: c.teksSekunder),
          ),
          Text(
            'Sisa kuota cendol hari ini: ${p.sisaCendolHariIni} '
            'dari ${MemberPlus.kuotaCendolHarian}',
            style: TextStyle(fontSize: 13, color: c.teksSekunder),
          ),
          Text(
            'Jeda sundul: ${MemberPlus.jedaSundul.inHours} jam',
            style: TextStyle(fontSize: 13, color: c.teksSekunder),
          ),
          const SizedBox(height: 10),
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

  Widget _infoModerator(BuildContext context, Moderator m) {
    final c = context.kaskus;
    final daftar =
        m.subforumDiampu.isEmpty ? '-' : m.subforumDiampu.join(', ');
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: dekorasiKartu(context),
      child: Text(
        'Subforum diampu: $daftar',
        style: TextStyle(color: c.teksUtama),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
    final service = widget.service;
    final aktif = service.penggunaAktif;
    final jumlahThreadSaya = service.daftarSubforum
        .expand((s) => s.daftarThread)
        .where((t) => t.penulis.id == aktif.id)
        .length;

    return Scaffold(
      appBar: AppBar(
        leading: widget.onBukaDrawer != null
            ? IconButton(
                tooltip: 'Buka menu',
                icon: const Icon(Icons.menu_rounded),
                onPressed: widget.onBukaDrawer,
              )
            : null,
        title: const Text('Profil'),
        actions: [
          IconButton(
            tooltip: 'Ganti pengguna',
            icon: const Icon(Icons.switch_account_outlined),
            onPressed: _pilihPengguna,
          ),
          IconButton(
            tooltip: 'Keluar',
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute<void>(
                builder: (_) => LoginScreen(service: widget.service),
              ),
              (route) => false,
            ),
          ),
        ],
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 740),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _kartuProfil(context, aktif),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: dekorasiKartu(context),
                child: IntrinsicHeight(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              '$jumlahThreadSaya',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: c.teksUtama,
                              ),
                            ),
                            Text(
                              'Thread dibuat',
                              style: TextStyle(
                                fontSize: 12,
                                color: c.teksSekunder,
                              ),
                            ),
                          ],
                        ),
                      ),
                      VerticalDivider(color: c.garis, width: 1),
                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              '${service.daftarSubforum.length}',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: c.teksUtama,
                              ),
                            ),
                            Text(
                              'Komunitas',
                              style: TextStyle(
                                fontSize: 12,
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
              const SizedBox(height: 12),
              Container(
                decoration: dekorasiKartu(context),
                child: const SaklarModeTema(),
              ),
              if (aktif is MemberPlus) ...[
                const SizedBox(height: 12),
                _infoPlus(context, aktif),
              ],
              if (aktif is Moderator) ...[
                const SizedBox(height: 12),
                _infoModerator(context, aktif),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
