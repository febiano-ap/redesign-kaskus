// ============================================================
// FILE: lib/widgets/kartu_thread.dart
// Card-based feed thread bergaya editorial (bersih, minim ornamen, mudah dipindai)
// ============================================================

import 'package:flutter/material.dart';

import '../models/thread.dart';
import '../services/format.dart';
import '../tema.dart';
import 'avatar_pengguna.dart';
import 'tombol_aksi_thread.dart';

/// Kartu thread bergaya modern card-based feed.
class KartuThread extends StatelessWidget {
  final Thread thread;
  final VoidCallback? onTap;
  final String? namaSubforum;
  final bool tampilkanBadgeHt;

  final int? jumlahCendol;
  final int jumlahBata;
  final bool aktifCendol;
  final bool aktifBata;
  final bool tersimpan;
  final VoidCallback? onCendol;
  final VoidCallback? onBata;
  final VoidCallback? onKomentar;
  final VoidCallback? onBookmark;

  const KartuThread({
    super.key,
    required this.thread,
    this.namaSubforum,
    this.tampilkanBadgeHt = false,
    this.onTap,
    this.jumlahCendol,
    this.jumlahBata = 0,
    this.aktifCendol = false,
    this.aktifBata = false,
    this.tersimpan = false,
    this.onCendol,
    this.onBata,
    this.onKomentar,
    this.onBookmark,
  });

  int _hitungCendolDefault() =>
      thread.balasan.fold<int>(0, (sum, b) => sum + b.jumlahCendol);

  Widget _barisMeta(BuildContext context) {
    final c = context.kaskus;
    return Row(
      children: [
        AvatarPengguna(pengguna: thread.penulis, radius: 11),
        const SizedBox(width: 7),
        Expanded(
          child: Row(
            children: [
              Flexible(
                child: Text(
                  thread.penulis.username,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: c.teksSekunder,
                  ),
                ),
              ),
              if (namaSubforum != null) ...[
                Text(
                  ' · ',
                  style: TextStyle(fontSize: 11.5, color: c.teksSekunder),
                ),
                Flexible(
                  child: Text(
                    namaSubforum!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w500,
                      color: c.teksSekunder,
                    ),
                  ),
                ),
              ],
              Text(
                ' · ',
                style: TextStyle(fontSize: 11.5, color: c.teksSekunder),
              ),
              Text(
                formatWaktu(thread.waktuBuat).split(' ').first,
                style: TextStyle(fontSize: 11.5, color: c.teksSekunder),
              ),
            ],
          ),
        ),
        if (tampilkanBadgeHt) ...[
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: warnaOranyeKaskus.withAlpha(context.modeGelap ? 46 : 22),
              borderRadius: BorderRadius.circular(5),
            ),
            child: const Text(
              'HT',
              style: TextStyle(
                color: warnaOranyeKaskus,
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ],
    );
  }

  /// Thumbnail membulat yang disesuaikan secara natural per jenis thread.
  Widget _thumbnail(BuildContext context) {
    final c = context.kaskus;
    final t = thread;

    if (t is ThreadVideo) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(radiusKartu),
        child: Container(
          width: 96,
          height: 70,
          color: const Color(0xFF141B24),
          child: Stack(
            children: [
              const Center(
                child: Icon(
                  Icons.play_circle_outline,
                  color: Colors.white,
                  size: 30,
                ),
              ),
              Positioned(
                right: 6,
                bottom: 5,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 1.5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withAlpha(185),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    t.durasiTeks,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (t is ThreadJualBeli) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(radiusKartu),
        child: Container(
          width: 88,
          height: 70,
          decoration: BoxDecoration(
            color: c.permukaanSekunder,
            borderRadius: BorderRadius.circular(radiusKartu),
            border: Border.all(color: c.garis),
          ),
          child: Stack(
            children: [
              Center(
                child: Icon(
                  Icons.sell_outlined,
                  color: c.teksSekunder,
                  size: 24,
                ),
              ),
              Positioned(
                left: 6,
                top: 6,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 1.5,
                  ),
                  decoration: BoxDecoration(
                    color: c.permukaan,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: c.garis),
                  ),
                  child: Text(
                    t.kondisi.label,
                    style: TextStyle(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w600,
                      color: c.teksUtama,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final topik = t is ThreadDiskusi ? t.topik : 'Diskusi';
    return ClipRRect(
      borderRadius: BorderRadius.circular(radiusKartu),
      child: Container(
        width: 84,
        height: 70,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: c.permukaanSekunder,
          borderRadius: BorderRadius.circular(radiusKartu),
          border: Border.all(color: c.garis),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.forum_outlined, size: 22, color: c.teksSekunder),
            const SizedBox(height: 4),
            Text(
              topik,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: c.teksSekunder,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
    final cuplikanAwal =
        thread.balasan.isNotEmpty ? thread.balasan.first.isi.trim() : null;
    final cendolTampil = jumlahCendol ?? _hitungCendolDefault();
    final jualBeli = thread is ThreadJualBeli;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        decoration: dekorasiKartu(context),
        clipBehavior: Clip.antiAlias,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _barisMeta(context),
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              thread.judul,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.25,
                                color: c.teksUtama,
                                height: 1.32,
                              ),
                            ),
                            const SizedBox(height: 5),
                            if (cuplikanAwal != null && cuplikanAwal.isNotEmpty)
                              Text(
                                cuplikanAwal,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: c.teksSekunder,
                                  height: 1.45,
                                ),
                              ),
                            const SizedBox(height: 5),
                            Text(
                              thread.ringkasanSingkat(),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: jualBeli
                                    ? FontWeight.w700
                                    : FontWeight.w400,
                                color: jualBeli ? c.teksUtama : c.teksSekunder,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 14),
                      _thumbnail(context),
                    ],
                  ),
                  const SizedBox(height: 12),
                  BarAksiThread(
                    jumlahCendol: cendolTampil,
                    jumlahBata: jumlahBata,
                    jumlahKomentar: thread.jumlahBalasan,
                    aktifCendol: aktifCendol,
                    aktifBata: aktifBata,
                    tersimpan: tersimpan,
                    onCendol: onCendol,
                    onBata: onBata,
                    onKomentar: onKomentar ?? onTap,
                    onBookmark: onBookmark,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
