// ============================================================
// FILE: lib/widgets/filter_feed_bar.dart
// Filter cepat feed (Hot Thread, Terbaru, Diikuti) bergaya tab editorial
// ============================================================

import 'package:flutter/material.dart';

import '../tema.dart';

/// 3 opsi filter cepat di bagian atas feed sesuai PRD.md.
enum FilterFeed {
  hotThread(label: 'Hot Thread'),
  terbaru(label: 'Terbaru'),
  diikuti(label: 'Diikuti');

  final String label;
  const FilterFeed({required this.label});
}

/// Bar tab filter cepat dengan garis indikator bawah yang rapi.
class FilterFeedBar extends StatelessWidget {
  final FilterFeed aktif;
  final ValueChanged<FilterFeed> onPilih;

  const FilterFeedBar({
    super.key,
    required this.aktif,
    required this.onPilih,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: c.garis)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (final filter in FilterFeed.values)
              _TabFilter(
                filter: filter,
                terpilih: filter == aktif,
                warnaAksen: filter == FilterFeed.hotThread
                    ? warnaOranyeKaskus
                    : c.primer,
                onTap: () => onPilih(filter),
              ),
          ],
        ),
      ),
    );
  }
}

class _TabFilter extends StatelessWidget {
  final FilterFeed filter;
  final bool terpilih;
  final Color warnaAksen;
  final VoidCallback onTap;

  const _TabFilter({
    required this.filter,
    required this.terpilih,
    required this.warnaAksen,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;

    return InkWell(
      onTap: onTap,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.fromLTRB(4, 8, 4, 10),
        margin: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: terpilih ? warnaAksen : Colors.transparent,
              width: 2.2,
            ),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (filter == FilterFeed.hotThread) ...[
              Icon(
                Icons.local_fire_department_rounded,
                size: 15,
                color: terpilih ? warnaOranyeKaskus : c.teksSekunder,
              ),
              const SizedBox(width: 4),
            ],
            Text(
              filter.label,
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: terpilih ? FontWeight.w600 : FontWeight.w500,
                color: terpilih ? warnaAksen : c.teksSekunder,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
