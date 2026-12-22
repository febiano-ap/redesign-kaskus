import 'package:flutter/material.dart';

import '../models/subforum.dart';
import '../tema.dart';

/// Tab Kategori: daftar semua subforum.
class KategoriTab extends StatelessWidget {
  final List<Subforum> daftarSubforum;
  final ValueChanged<Subforum> onBuka;

  const KategoriTab({
    super.key,
    required this.daftarSubforum,
    required this.onBuka,
  });

  IconData _ikon(String id) => switch (id) {
        'obrolan' => Icons.forum_outlined,
        'fjb' => Icons.storefront_outlined,
        'video' => Icons.play_circle_outline,
        _ => Icons.topic_outlined,
      };

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Jelajahi kategori',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const Text('Pilih ruang obrolan yang kamu suka'),
        const SizedBox(height: 14),
        for (final s in daftarSubforum)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Material(
              color: Colors.white,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(color: warnaGaris),
              ),
              child: ListTile(
                onTap: () => onBuka(s),
                contentPadding: const EdgeInsets.all(14),
                leading: CircleAvatar(
                  radius: 26,
                  backgroundColor: switch (s.id) {
                    'fjb' => const Color(0xFFDDF3E4),
                    'video' => const Color(0xFFFDE2E2),
                    _ => const Color(0xFFE0E9FB),
                  },
                  child: Icon(_ikon(s.id), color: warnaTinta),
                ),
                title: Text(
                  s.nama,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(s.deskripsi),
                trailing: Text('${s.jumlahThread} thread'),
              ),
            ),
          ),
      ],
    );
  }
}
