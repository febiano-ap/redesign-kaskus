// ============================================================
// FILE: lib/screens/detail_thread_screen.dart
// ============================================================

import 'package:flutter/material.dart';

import '../models/balasan.dart';
import '../models/subforum.dart';
import '../models/thread.dart';
import '../services/format.dart';
import '../services/forum_service.dart';
import '../tema.dart';
import '../widgets/avatar_pengguna.dart';
import '../widgets/kartu_balasan.dart';
import '../widgets/lencana_peran.dart';

/// Isi thread beserta semua balasannya.
class DetailThreadScreen extends StatefulWidget {
  final ForumService service;
  final Subforum subforum;
  final Thread thread;

  const DetailThreadScreen({
    super.key,
    required this.service,
    required this.subforum,
    required this.thread,
  });

  @override
  State<DetailThreadScreen> createState() => _DetailThreadScreenState();
}

class _DetailThreadScreenState extends State<DetailThreadScreen> {
  final TextEditingController _balasC = TextEditingController();
  Balasan? _dikutip;

  @override
  void dispose() {
    _balasC.dispose();
    super.dispose();
  }

  void _pesan(String teks) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(teks)));
  }

  void _kirim() {
    final balasan = widget.service.kirimBalasan(
      widget.thread,
      _balasC.text,
      dikutip: _dikutip,
    );
    if (balasan == null) {
      _pesan('Tulis isi balasan dulu.');
      return;
    }
    setState(() {
      _balasC.clear();
      _dikutip = null;
    });
  }

  void _cendol(Balasan balasan) {
    final galat = widget.service.beriCendol(balasan);
    setState(() {});
    _pesan(galat ?? 'Cendol terkirim.');
  }

  void _hapus() {
    final galat = widget.service.hapusThread(widget.subforum, widget.thread);
    if (galat != null) {
      _pesan(galat);
      return;
    }
    Navigator.of(context).pop();
  }

  /// Info tambahan yang berbeda untuk tiap jenis thread.
  Widget _infoJenis(BuildContext context) {
    final c = context.kaskus;
    final t = widget.thread;
    final List<String> baris;
    if (t is ThreadJualBeli) {
      baris = [
        'Harga: ${formatRupiah(t.harga)}',
        'Lokasi: ${t.lokasi}',
        'Kondisi: ${t.kondisi.label}',
      ];
    } else if (t is ThreadVideo) {
      baris = ['Video: ${t.urlVideo}', 'Durasi: ${t.durasiTeks}'];
    } else if (t is ThreadDiskusi) {
      baris = ['Topik: ${t.topik}'];
    } else {
      return const SizedBox.shrink();
    }
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: dekorasiKartu(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final b in baris)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Text(b, style: TextStyle(color: c.teksUtama)),
            ),
        ],
      ),
    );
  }

  Widget _kotakBalas(BuildContext context, Balasan? dikutip) {
    final c = context.kaskus;
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      decoration: BoxDecoration(
        color: c.permukaan,
        border: Border(top: BorderSide(color: c.garis)),
      ),
      child: SafeArea(
        top: false,
        child: Align(
          alignment: Alignment.center,
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 820),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (dikutip != null)
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Mengutip ${dikutip.penulis.username}',
                          style: TextStyle(
                            fontSize: 12,
                            color: c.primer,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: 'Batal kutip',
                        icon: const Icon(Icons.close, size: 18),
                        onPressed: () => setState(() => _dikutip = null),
                      ),
                    ],
                  ),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _balasC,
                        minLines: 1,
                        maxLines: 3,
                        decoration: InputDecoration(
                          hintText:
                              'Balas sebagai ${widget.service.penggunaAktif.username}',
                          isDense: true,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      tooltip: 'Kirim balasan',
                      icon: Icon(Icons.send, color: c.primer),
                      onPressed: _kirim,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
    final service = widget.service;
    final thread = widget.thread;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Thread'),
        actions: [
          if (service.bisaMencobaHapus(thread))
            IconButton(
              tooltip: 'Hapus thread',
              icon: const Icon(Icons.delete_outline),
              onPressed: _hapus,
            ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text(
                      thread.judul,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: c.teksUtama,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        AvatarPengguna(pengguna: thread.penulis, radius: 14),
                        Text(
                          thread.penulis.username,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: c.teksUtama,
                          ),
                        ),
                        LencanaPeran(pengguna: thread.penulis),
                        Text(
                          formatWaktu(thread.waktuBuat),
                          style: TextStyle(
                            fontSize: 12,
                            color: c.teksSekunder,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _infoJenis(context),
                    const SizedBox(height: 20),
                    Text(
                      'Balasan (${thread.jumlahBalasan})',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: c.teksUtama,
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (thread.balasan.isEmpty)
                      Text(
                        'Belum ada balasan.',
                        style: TextStyle(color: c.teksSekunder),
                      ),
                    for (final b in thread.balasan)
                      KartuBalasan(
                        balasan: b,
                        onCendol: () => _cendol(b),
                        onKutip: () => setState(() => _dikutip = b),
                      ),
                  ],
                ),
              ),
            ),
          ),
          _kotakBalas(context, _dikutip),
        ],
      ),
    );
  }
}
