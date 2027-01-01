// ============================================================
// FILE: lib/screens/beranda_tab.dart
// Feed Beranda card-based: langsung ke pencarian, filter cepat, & thread
// ============================================================

import 'package:flutter/material.dart';

import '../models/subforum.dart';
import '../models/thread.dart';
import '../services/interaksi_feed_service.dart';
import '../tema.dart';
import '../widgets/filter_feed_bar.dart';
import '../widgets/kartu_thread.dart';

/// Tab Beranda: feed thread card-based dengan Search Bar real-time,
/// filter cepat (Hot Thread, Terbaru, Diikuti), dan aksi Cendol/Bata/Bookmark.
class BerandaTab extends StatefulWidget {
  final List<Subforum> daftarSubforum;
  final String username;
  final void Function(Subforum, Thread) onBuka;
  final InteraksiFeedService? interaksi;

  const BerandaTab({
    super.key,
    required this.daftarSubforum,
    required this.username,
    required this.onBuka,
    this.interaksi,
  });

  @override
  State<BerandaTab> createState() => _BerandaTabState();
}

class _BerandaTabState extends State<BerandaTab> {
  final TextEditingController _cariC = TextEditingController();
  InteraksiFeedService? _interaksiLokal;
  String _cari = '';
  FilterFeed _filter = FilterFeed.terbaru;

  InteraksiFeedService get _interaksi =>
      widget.interaksi ?? (_interaksiLokal ??= InteraksiFeedService());

  @override
  void dispose() {
    _cariC.dispose();
    _interaksiLokal?.dispose();
    super.dispose();
  }

  List<({Subforum subforum, Thread thread})> _susunFeed(
    InteraksiFeedService interaksi,
  ) {
    final daftar = <({Subforum subforum, Thread thread})>[
      for (final s in widget.daftarSubforum)
        for (final t in s.daftarThread) (subforum: s, thread: t),
    ];

    final tersaringFilter = switch (_filter) {
      FilterFeed.diikuti => daftar
          .where((e) => interaksi.mengikutiSubforum(e.subforum.id))
          .toList(),
      FilterFeed.hotThread || FilterFeed.terbaru => daftar,
    };

    switch (_filter) {
      case FilterFeed.hotThread:
        tersaringFilter.sort((a, b) {
          final cmp =
              interaksi.skorHot(b.thread).compareTo(interaksi.skorHot(a.thread));
          if (cmp != 0) return cmp;
          return b.thread.waktuBuat.compareTo(a.thread.waktuBuat);
        });
      case FilterFeed.terbaru:
      case FilterFeed.diikuti:
        tersaringFilter.sort(
          (a, b) => b.thread.waktuBuat.compareTo(a.thread.waktuBuat),
        );
    }

    if (_cari.isEmpty) return tersaringFilter;

    return tersaringFilter.where((e) {
      final judul = e.thread.judul.toLowerCase();
      final kategori = e.subforum.nama.toLowerCase();
      final ringkasan = e.thread.ringkasanSingkat().toLowerCase();
      return judul.contains(_cari) ||
          kategori.contains(_cari) ||
          ringkasan.contains(_cari);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
    final interaksi = _interaksi;

    return ListenableBuilder(
      listenable: interaksi,
      builder: (context, _) {
        final hasil = _susunFeed(interaksi);

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 92),
          children: [
            TextField(
              controller: _cariC,
              onChanged: (v) => setState(() => _cari = v.trim().toLowerCase()),
              decoration: InputDecoration(
                hintText: 'Cari thread, topik, atau komunitas...',
                prefixIcon: Icon(
                  Icons.search_rounded,
                  size: 20,
                  color: c.teksSekunder,
                ),
                suffixIcon: _cari.isNotEmpty
                    ? IconButton(
                        tooltip: 'Bersihkan pencarian',
                        icon: Icon(
                          Icons.close_rounded,
                          size: 18,
                          color: c.teksSekunder,
                        ),
                        onPressed: () {
                          _cariC.clear();
                          setState(() => _cari = '');
                        },
                      )
                    : null,
              ),
            ),
            const SizedBox(height: 12),
            FilterFeedBar(
              aktif: _filter,
              onPilih: (f) => setState(() => _filter = f),
            ),
            const SizedBox(height: 14),
            if (hasil.isEmpty)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 32,
                ),
                decoration: dekorasiKartu(context),
                child: Column(
                  children: [
                    Icon(
                      Icons.search_off_rounded,
                      size: 32,
                      color: c.teksSekunder,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Thread tidak ditemukan.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: c.teksUtama,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Coba ubah kata kunci pencarian atau pilih tab lain.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12.5, color: c.teksSekunder),
                    ),
                  ],
                ),
              ),
            for (final e in hasil)
              KartuThread(
                thread: e.thread,
                namaSubforum: e.subforum.nama,
                tampilkanBadgeHt: _filter == FilterFeed.hotThread ||
                    interaksi.apakahHotThread(e.thread),
                jumlahCendol: interaksi.totalCendol(e.thread),
                jumlahBata: interaksi.totalBata(e.thread),
                aktifCendol: interaksi.sudahCendol(e.thread.id),
                aktifBata: interaksi.sudahBata(e.thread.id),
                tersimpan: interaksi.sudahDisimpan(e.thread.id),
                onCendol: () => interaksi.toggleCendol(e.thread),
                onBata: () => interaksi.toggleBata(e.thread),
                onBookmark: () => interaksi.toggleBookmark(e.thread),
                onKomentar: () => widget.onBuka(e.subforum, e.thread),
                onTap: () => widget.onBuka(e.subforum, e.thread),
              ),
          ],
        );
      },
    );
  }
}
