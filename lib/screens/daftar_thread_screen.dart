// ============================================================
// FILE: lib/screens/daftar_thread_screen.dart
// ============================================================

import 'package:flutter/material.dart';

import '../models/subforum.dart';
import '../models/thread.dart';
import '../services/forum_service.dart';
import '../tema.dart';
import '../widgets/kartu_thread.dart';
import 'buat_thread_screen.dart';
import 'detail_thread_screen.dart';

/// Daftar thread di dalam satu subforum, lengkap dengan aturannya.
class DaftarThreadScreen extends StatefulWidget {
  final ForumService service;
  final Subforum subforum;

  const DaftarThreadScreen({
    super.key,
    required this.service,
    required this.subforum,
  });

  @override
  State<DaftarThreadScreen> createState() => _DaftarThreadScreenState();
}

class _DaftarThreadScreenState extends State<DaftarThreadScreen> {
  Future<void> _buatThread() async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => BuatThreadScreen(
          service: widget.service,
          subforum: widget.subforum,
        ),
      ),
    );
    if (mounted) setState(() {});
  }

  Future<void> _bukaThread(Thread thread) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => DetailThreadScreen(
          service: widget.service,
          subforum: widget.subforum,
          thread: thread,
        ),
      ),
    );
    if (mounted) setState(() {});
  }

  Widget _blokAturan() {
    final aturan = widget.subforum.daftarAturan;
    // Material (bukan Container berwarna) supaya ListTile di dalamnya
    // punya permukaan sendiri untuk warna latar dan efek sentuh.
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.white,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: warnaGaris),
        ),
        child: ExpansionTile(
          shape: const Border(),
          collapsedShape: const Border(),
          title: Text(
            'Aturan subforum (${aturan.length})',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          children: [
            for (final a in aturan)
              ListTile(
                dense: true,
                title: Text(a.nama),
                subtitle: Text(a.deskripsi),
                trailing: a.wajibVerifikasi
                    ? const Icon(Icons.verified_outlined)
                    : null,
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final subforum = widget.subforum;
    final daftarThread = subforum.threadTerbaru(batas: subforum.jumlahThread);
    final namaModerator = subforum.daftarModerator
        .map((m) => m.username)
        .join(', ');

    return Scaffold(
      appBar: AppBar(title: Text(subforum.nama)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _buatThread,
        icon: const Icon(Icons.add),
        label: const Text('Buat thread'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
        children: [
          if (subforum.daftarAturan.isNotEmpty) _blokAturan(),
          if (namaModerator.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text('Moderator: $namaModerator'),
            ),
          if (daftarThread.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: Text('Belum ada thread di subforum ini.')),
            ),
          for (final t in daftarThread)
            KartuThread(thread: t, onTap: () => _bukaThread(t)),
        ],
      ),
    );
  }
}
