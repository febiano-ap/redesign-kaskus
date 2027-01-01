// ============================================================
// FILE: lib/screens/daftar_thread_screen.dart
// ============================================================

import 'package:flutter/material.dart';

import '../models/subforum.dart';
import '../models/thread.dart';
import '../services/forum_service.dart';
import '../services/interaksi_feed_service.dart';
import '../tema.dart';
import '../widgets/kartu_thread.dart';
import 'buat_thread_screen.dart';
import 'detail_thread_screen.dart';

/// Daftar thread di dalam satu subforum, lengkap dengan aturannya.
class DaftarThreadScreen extends StatefulWidget {
  final ForumService service;
  final Subforum subforum;
  final InteraksiFeedService? interaksi;

  const DaftarThreadScreen({
    super.key,
    required this.service,
    required this.subforum,
    this.interaksi,
  });

  @override
  State<DaftarThreadScreen> createState() => _DaftarThreadScreenState();
}

class _DaftarThreadScreenState extends State<DaftarThreadScreen> {
  InteraksiFeedService? _interaksiLokal;

  InteraksiFeedService get _interaksi =>
      widget.interaksi ?? (_interaksiLokal ??= InteraksiFeedService());

  @override
  void dispose() {
    _interaksiLokal?.dispose();
    super.dispose();
  }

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

  Widget _blokAturan(BuildContext context) {
    final c = context.kaskus;
    final aturan = widget.subforum.daftarAturan;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        decoration: dekorasiKartu(context),
        clipBehavior: Clip.antiAlias,
        child: Material(
          color: Colors.transparent,
          child: ExpansionTile(
            shape: const Border(),
            collapsedShape: const Border(),
            title: Text(
              'Aturan subforum (${aturan.length})',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: c.teksUtama,
              ),
            ),
            children: [
              for (final a in aturan)
                ListTile(
                  dense: true,
                  title: Text(a.nama, style: TextStyle(color: c.teksUtama)),
                  subtitle: Text(
                    a.deskripsi,
                    style: TextStyle(color: c.teksSekunder),
                  ),
                  trailing: a.wajibVerifikasi
                      ? Icon(Icons.verified_outlined, color: c.primer)
                      : null,
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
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
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: ListenableBuilder(
            listenable: _interaksi,
            builder: (context, _) => ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 88),
              children: [
                if (subforum.daftarAturan.isNotEmpty) _blokAturan(context),
                if (namaModerator.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(
                      'Moderator: $namaModerator',
                      style: TextStyle(color: c.teksSekunder),
                    ),
                  ),
                if (daftarThread.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Center(
                      child: Text(
                        'Belum ada thread di subforum ini.',
                        style: TextStyle(color: c.teksSekunder),
                      ),
                    ),
                  ),
                for (final t in daftarThread)
                  KartuThread(
                    thread: t,
                    jumlahCendol: _interaksi.totalCendol(t),
                    jumlahBata: _interaksi.totalBata(t),
                    aktifCendol: _interaksi.sudahCendol(t.id),
                    aktifBata: _interaksi.sudahBata(t.id),
                    tersimpan: _interaksi.sudahDisimpan(t.id),
                    onCendol: () => _interaksi.toggleCendol(t),
                    onBata: () => _interaksi.toggleBata(t),
                    onBookmark: () => _interaksi.toggleBookmark(t),
                    onKomentar: () => _bukaThread(t),
                    onTap: () => _bukaThread(t),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
