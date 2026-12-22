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
                leading: Icon(_ikon(s.id), color: warnaTinta),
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
