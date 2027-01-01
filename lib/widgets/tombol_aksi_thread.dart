// ============================================================
// FILE: lib/widgets/tombol_aksi_thread.dart
// Tombol interaktif Cendol, Bata, Komentar, & Bookmark bergaya minimalis
// ============================================================

import 'package:flutter/material.dart';

import '../tema.dart';

/// Bar aksi interaktif di bagian bawah kartu thread:
/// pasangan Cendol (hijau) | Bata (merah), Komentar, dan Bookmark.
class BarAksiThread extends StatelessWidget {
  final int jumlahCendol;
  final int jumlahBata;
  final int jumlahKomentar;
  final bool aktifCendol;
  final bool aktifBata;
  final bool tersimpan;
  final VoidCallback? onCendol;
  final VoidCallback? onBata;
  final VoidCallback? onKomentar;
  final VoidCallback? onBookmark;

  const BarAksiThread({
    super.key,
    required this.jumlahCendol,
    required this.jumlahBata,
    required this.jumlahKomentar,
    this.aktifCendol = false,
    this.aktifBata = false,
    this.tersimpan = false,
    this.onCendol,
    this.onBata,
    this.onKomentar,
    this.onBookmark,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
    final gelap = context.modeGelap;

    final warnaBorderVote = aktifCendol
        ? warnaCendol.withAlpha(110)
        : aktifBata
            ? warnaBata.withAlpha(110)
            : c.garis;

    final warnaLatarVote = aktifCendol
        ? warnaCendol.withAlpha(gelap ? 32 : 16)
        : aktifBata
            ? warnaBata.withAlpha(gelap ? 32 : 16)
            : c.permukaanSekunder.withAlpha(gelap ? 150 : 180);

    return LayoutBuilder(
      builder: (context, constraints) {
        final tampilLabel = constraints.maxWidth >= 460;
        return Row(
          children: [
            // Pasangan reputasi Cendol | Bata dalam satu kontrol yang rapi.
            AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              decoration: BoxDecoration(
                color: warnaLatarVote,
                borderRadius: BorderRadius.circular(radiusPil),
                border: Border.all(color: warnaBorderVote),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _TombolVote(
                    ikon: aktifCendol
                        ? Icons.thumb_up_rounded
                        : Icons.thumb_up_outlined,
                    label: tampilLabel ? 'Cendol' : null,
                    angka: jumlahCendol,
                    aktif: aktifCendol,
                    warnaAktif: warnaCendol,
                    tooltip: 'Beri Cendol',
                    radius: const BorderRadius.horizontal(
                      left: Radius.circular(radiusPil),
                    ),
                    onTap: onCendol,
                  ),
                  Container(width: 1, height: 16, color: c.garis),
                  _TombolVote(
                    ikon: aktifBata
                        ? Icons.thumb_down_rounded
                        : Icons.thumb_down_outlined,
                    label: tampilLabel ? 'Bata' : null,
                    angka: jumlahBata,
                    aktif: aktifBata,
                    warnaAktif: warnaBata,
                    tooltip: 'Beri Bata',
                    radius: const BorderRadius.horizontal(
                      right: Radius.circular(radiusPil),
                    ),
                    onTap: onBata,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            // Tombol Komentar bergaya ghost (tanpa kotak berat).
            Tooltip(
              message: 'Lihat komentar',
              child: InkWell(
                borderRadius: BorderRadius.circular(radiusPil),
                onTap: onKomentar,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.chat_bubble_outline,
                        size: 16,
                        color: c.teksSekunder,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        '$jumlahKomentar',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                          color: c.teksSekunder,
                        ),
                      ),
                      if (tampilLabel) ...[
                        const SizedBox(width: 4),
                        Text(
                          'Komentar',
                          style: TextStyle(
                            fontSize: 12,
                            color: c.teksSekunder,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            const Spacer(),
            _TombolBookmark(tersimpan: tersimpan, onTap: onBookmark),
          ],
        );
      },
    );
  }
}

class _TombolVote extends StatefulWidget {
  final IconData ikon;
  final String? label;
  final int angka;
  final bool aktif;
  final Color warnaAktif;
  final String tooltip;
  final BorderRadius radius;
  final VoidCallback? onTap;

  const _TombolVote({
    required this.ikon,
    required this.angka,
    required this.aktif,
    required this.warnaAktif,
    required this.tooltip,
    required this.radius,
    this.label,
    this.onTap,
  });

  @override
  State<_TombolVote> createState() => _TombolVoteState();
}

class _TombolVoteState extends State<_TombolVote> {
  bool _memantul = false;

  void _tekan() {
    if (widget.onTap == null) return;
    setState(() => _memantul = true);
    widget.onTap!.call();
    Future<void>.delayed(const Duration(milliseconds: 120), () {
      if (mounted) setState(() => _memantul = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
    final warna = widget.aktif ? widget.warnaAktif : c.teksSekunder;

    return Tooltip(
      message: widget.tooltip,
      child: InkWell(
        borderRadius: widget.radius,
        onTap: widget.onTap == null ? null : _tekan,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedScale(
                scale: _memantul ? 1.2 : 1.0,
                duration: const Duration(milliseconds: 120),
                curve: Curves.easeOut,
                child: Icon(widget.ikon, size: 15, color: warna),
              ),
              if (widget.label != null) ...[
                const SizedBox(width: 4),
                Text(
                  widget.label!,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight:
                        widget.aktif ? FontWeight.w600 : FontWeight.w500,
                    color: warna,
                  ),
                ),
              ],
              const SizedBox(width: 5),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 140),
                child: Text(
                  '${widget.angka}',
                  key: ValueKey<int>(widget.angka),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: widget.aktif ? widget.warnaAktif : c.teksUtama,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TombolBookmark extends StatefulWidget {
  final bool tersimpan;
  final VoidCallback? onTap;

  const _TombolBookmark({required this.tersimpan, this.onTap});

  @override
  State<_TombolBookmark> createState() => _TombolBookmarkState();
}

class _TombolBookmarkState extends State<_TombolBookmark> {
  bool _memantul = false;

  void _tekan() {
    if (widget.onTap == null) return;
    setState(() => _memantul = true);
    widget.onTap!.call();
    Future<void>.delayed(const Duration(milliseconds: 120), () {
      if (mounted) setState(() => _memantul = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
    final aktif = widget.tersimpan;

    return Tooltip(
      message: aktif ? 'Hapus dari Tersimpan' : 'Simpan thread',
      child: InkWell(
        borderRadius: BorderRadius.circular(radiusPil),
        onTap: widget.onTap == null ? null : _tekan,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: AnimatedScale(
            scale: _memantul ? 1.2 : 1.0,
            duration: const Duration(milliseconds: 120),
            child: Icon(
              aktif ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
              size: 19,
              color: aktif ? c.primer : c.teksSekunder,
            ),
          ),
        ),
      ),
    );
  }
}
