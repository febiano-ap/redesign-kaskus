import 'package:flutter/material.dart';

import '../models/subforum.dart';
import '../models/thread.dart';
import '../widgets/kartu_thread.dart';

/// Tab Beranda: thread terbaru dari semua subforum.
class BerandaTab extends StatelessWidget {
  final List<Subforum> daftarSubforum;
  final void Function(Subforum, Thread) onBuka;

  const BerandaTab({
    super.key,
    required this.daftarSubforum,
    required this.onBuka,
  });

  @override
  Widget build(BuildContext context) {
    final semua = [
      for (final s in daftarSubforum)
        for (final t in s.daftarThread) (subforum: s, thread: t),
    ]..sort((a, b) => b.thread.waktuBuat.compareTo(a.thread.waktuBuat));

    if (semua.isEmpty) return const Center(child: Text('Belum ada thread.'));

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        for (final e in semua)
          KartuThread(
            thread: e.thread,
            onTap: () => onBuka(e.subforum, e.thread),
          ),
      ],
    );
  }
}
