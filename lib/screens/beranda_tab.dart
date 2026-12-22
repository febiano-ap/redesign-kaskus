import 'package:flutter/material.dart';

import '../models/subforum.dart';
import '../models/thread.dart';
import '../tema.dart';
import '../widgets/kartu_thread.dart';

/// Tab Beranda: thread terbaru dari semua subforum.
class BerandaTab extends StatefulWidget {
  final List<Subforum> daftarSubforum;
  final String username;
  final void Function(Subforum, Thread) onBuka;

  const BerandaTab({
    super.key,
    required this.daftarSubforum,
    required this.username,
    required this.onBuka,
  });

  @override
  State<BerandaTab> createState() => _BerandaTabState();
}

class _BerandaTabState extends State<BerandaTab> {
  String _cari = '';

  @override
  Widget build(BuildContext context) {
    final semua = [
      for (final s in widget.daftarSubforum)
        for (final t in s.daftarThread) (subforum: s, thread: t),
    ]..sort((a, b) => b.thread.waktuBuat.compareTo(a.thread.waktuBuat));
    final hasil = semua
        .where((e) => e.thread.judul.toLowerCase().contains(_cari))
        .toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [warnaTinta, Color(0xFF3B5488)],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Halo, ${widget.username} 👋',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Thread: ${semua.length} • Kategori: '
                '${widget.daftarSubforum.length}',
                style: const TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        TextField(
          onChanged: (v) => setState(() => _cari = v.toLowerCase()),
          decoration: InputDecoration(
            hintText: 'Cari judul thread',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: const BorderSide(color: warnaGaris),
            ),
          ),
        ),
        const SizedBox(height: 18),
        const Text(
          'Thread terbaru',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        if (hasil.isEmpty) const Text('Thread tidak ditemukan.'),
        for (final e in hasil)
          KartuThread(
            thread: e.thread,
            namaSubforum: e.subforum.nama,
            onTap: () => widget.onBuka(e.subforum, e.thread),
          ),
      ],
    );
  }
}
