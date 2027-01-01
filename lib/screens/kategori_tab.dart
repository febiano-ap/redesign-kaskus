// ============================================================
// FILE: lib/screens/kategori_tab.dart
// ============================================================

import 'package:flutter/material.dart';

import '../models/subforum.dart';
import '../tema.dart';

/// Tab Komunitas / Forum: daftar subforum dalam tampilan bersih & rapi.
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
        'sfth' => Icons.auto_stories_outlined,
        'otomotif' => Icons.directions_car_outlined,
        _ => Icons.topic_outlined,
      };

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 92),
      children: [
        Text(
          'Komunitas & Forum',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
            color: c.teksUtama,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          'Pilih subforum untuk membaca atau membuat thread baru.',
          style: TextStyle(fontSize: 13, color: c.teksSekunder),
        ),
        const SizedBox(height: 14),
        Container(
          decoration: dekorasiKartu(context),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              for (var i = 0; i < daftarSubforum.length; i++) ...[
                if (i > 0) Divider(color: c.garis),
                _BarisSubforum(
                  subforum: daftarSubforum[i],
                  ikon: _ikon(daftarSubforum[i].id),
                  onTap: () => onBuka(daftarSubforum[i]),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _BarisSubforum extends StatelessWidget {
  final Subforum subforum;
  final IconData ikon;
  final VoidCallback onTap;

  const _BarisSubforum({
    required this.subforum,
    required this.ikon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: c.permukaanSekunder,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: c.garis),
                ),
                child: Icon(ikon, size: 20, color: c.teksUtama),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subforum.nama,
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                        color: c.teksUtama,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subforum.deskripsi,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12.5, color: c.teksSekunder),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Text(
                '${subforum.jumlahThread} thread',
                style: TextStyle(fontSize: 12, color: c.teksSekunder),
              ),
              const SizedBox(width: 4),
              Icon(
                Icons.chevron_right_rounded,
                size: 18,
                color: c.teksSekunder,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
