// ============================================================
// FILE: lib/widgets/halaman_menu_inti.dart
// Tampilan modular untuk menu Hot Thread, FJB, Tersimpan, & Notifikasi
// ============================================================

import 'package:flutter/material.dart';

import '../models/subforum.dart';
import '../models/thread.dart';
import '../services/format.dart';
import '../services/interaksi_feed_service.dart';
import '../tema.dart';
import 'filter_feed_bar.dart';
import 'kartu_thread.dart';

/// Item pasangan subforum dan thread untuk daftar lintas kategori.
typedef ItemThread = ({Subforum subforum, Thread thread});

/// Tab Hot Thread (HT): feed card-based terpopuler berdasarkan Cendol & balasan,
/// dilengkapi filter cepat (Hot Thread, Terbaru, Diikuti) & tombol aksi interaktif.
class HotThreadTab extends StatefulWidget {
  final List<Subforum> daftarSubforum;
  final void Function(Subforum, Thread) onBuka;
  final InteraksiFeedService? interaksi;

  const HotThreadTab({
    super.key,
    required this.daftarSubforum,
    required this.onBuka,
    this.interaksi,
  });

  @override
  State<HotThreadTab> createState() => _HotThreadTabState();
}

class _HotThreadTabState extends State<HotThreadTab> {
  InteraksiFeedService? _interaksiLokal;
  FilterFeed _filter = FilterFeed.hotThread;

  InteraksiFeedService get _interaksi =>
      widget.interaksi ?? (_interaksiLokal ??= InteraksiFeedService());

  @override
  void dispose() {
    _interaksiLokal?.dispose();
    super.dispose();
  }

  List<ItemThread> _susunDaftar(InteraksiFeedService interaksi) {
    final semua = <ItemThread>[
      for (final s in widget.daftarSubforum)
        for (final t in s.daftarThread) (subforum: s, thread: t),
    ];

    final tersaring = switch (_filter) {
      FilterFeed.diikuti => semua
          .where((e) => interaksi.mengikutiSubforum(e.subforum.id))
          .toList(),
      FilterFeed.hotThread || FilterFeed.terbaru => semua,
    };

    switch (_filter) {
      case FilterFeed.hotThread:
        tersaring.sort((a, b) {
          final cmp =
              interaksi.skorHot(b.thread).compareTo(interaksi.skorHot(a.thread));
          if (cmp != 0) return cmp;
          return b.thread.waktuBuat.compareTo(a.thread.waktuBuat);
        });
      case FilterFeed.terbaru:
      case FilterFeed.diikuti:
        tersaring.sort(
          (a, b) => b.thread.waktuBuat.compareTo(a.thread.waktuBuat),
        );
    }

    return tersaring;
  }

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
    final interaksi = _interaksi;

    return ListenableBuilder(
      listenable: interaksi,
      builder: (context, _) {
        final daftar = _susunDaftar(interaksi);
        final totalCendolSemua = daftar.fold<int>(
          0,
          (sum, item) => sum + interaksi.totalCendol(item.thread),
        );

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 92),
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.local_fire_department_rounded,
                            color: warnaOranyeKaskus,
                            size: 20,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Hot Thread',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.3,
                              color: c.teksUtama,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Diskusi teraktif dan paling banyak Cendol hari ini.',
                        style: TextStyle(fontSize: 13, color: c.teksSekunder),
                      ),
                    ],
                  ),
                ),
                Text(
                  '${daftar.length} thread · $totalCendolSemua Cendol',
                  style: TextStyle(fontSize: 12, color: c.teksSekunder),
                ),
              ],
            ),
            const SizedBox(height: 12),
            FilterFeedBar(
              aktif: _filter,
              onPilih: (f) => setState(() => _filter = f),
            ),
            const SizedBox(height: 14),
            if (daftar.isEmpty)
              const _KotakKosong(
                ikon: Icons.local_fire_department_outlined,
                judul: 'Belum ada Hot Thread',
                deskripsi: 'Mulai diskusi baru agar thread-mu masuk daftar HT.',
              )
            else
              for (final item in daftar)
                KartuThread(
                  thread: item.thread,
                  namaSubforum: item.subforum.nama,
                  tampilkanBadgeHt: true,
                  jumlahCendol: interaksi.totalCendol(item.thread),
                  jumlahBata: interaksi.totalBata(item.thread),
                  aktifCendol: interaksi.sudahCendol(item.thread.id),
                  aktifBata: interaksi.sudahBata(item.thread.id),
                  tersimpan: interaksi.sudahDisimpan(item.thread.id),
                  onCendol: () => interaksi.toggleCendol(item.thread),
                  onBata: () => interaksi.toggleBata(item.thread),
                  onBookmark: () => interaksi.toggleBookmark(item.thread),
                  onKomentar: () => widget.onBuka(item.subforum, item.thread),
                  onTap: () => widget.onBuka(item.subforum, item.thread),
                ),
          ],
        );
      },
    );
  }
}

/// Tab FJB (Jual Beli): grid marketplace 2 kolom (atau 3 di layar lebar).
class FjbTab extends StatelessWidget {
  final List<Subforum> daftarSubforum;
  final void Function(Subforum, Thread) onBuka;

  const FjbTab({
    super.key,
    required this.daftarSubforum,
    required this.onBuka,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
    final barang = <({Subforum subforum, ThreadJualBeli thread})>[
      for (final s in daftarSubforum)
        for (final t in s.daftarThread)
          if (t is ThreadJualBeli) (subforum: s, thread: t),
    ]..sort((a, b) => b.thread.waktuBuat.compareTo(a.thread.waktuBuat));

    if (barang.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _KotakKosong(
            ikon: Icons.storefront_outlined,
            judul: 'Belum ada lapak FJB',
            deskripsi: 'Buat thread jenis Jual Beli untuk mulai berjualan.',
          ),
        ],
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final kolom = constraints.maxWidth >= 700 ? 3 : 2;
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 92),
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Forum Jual Beli',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.3,
                          color: c.teksUtama,
                        ),
                      ),
                      Text(
                        '${barang.length} barang ditawarkan anggota komunitas',
                        style: TextStyle(fontSize: 13, color: c.teksSekunder),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: barang.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: kolom,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                mainAxisExtent: 234,
              ),
              itemBuilder: (context, i) {
                final item = barang[i];
                return _KartuProdukFjb(
                  thread: item.thread,
                  onTap: () => onBuka(item.subforum, item.thread),
                );
              },
            ),
          ],
        );
      },
    );
  }
}

class _KartuProdukFjb extends StatelessWidget {
  final ThreadJualBeli thread;
  final VoidCallback onTap;

  const _KartuProdukFjb({required this.thread, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
    final baru = thread.kondisi == KondisiBarang.baru;

    return Container(
      decoration: dekorasiKartu(context),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 108,
                width: double.infinity,
                color: c.permukaanSekunder,
                child: Stack(
                  children: [
                    Center(
                      child: Icon(
                        Icons.sell_outlined,
                        size: 32,
                        color: c.teksSekunder,
                      ),
                    ),
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: c.permukaan,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(color: c.garis),
                        ),
                        child: Text(
                          thread.kondisi.label,
                          style: TextStyle(
                            color: baru ? c.cendol : c.teksUtama,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        thread.judul,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: c.teksUtama,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        formatRupiah(thread.harga),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: c.teksUtama,
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            size: 13,
                            color: c.teksSekunder,
                          ),
                          const SizedBox(width: 3),
                          Expanded(
                            child: Text(
                              '${thread.lokasi} · ${thread.penulis.username}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11,
                                color: c.teksSekunder,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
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

/// Tab Tersimpan (Bookmark) dengan tampilan empty state jika belum ada data.
class TersimpanTab extends StatelessWidget {
  final List<ItemThread> daftarTersimpan;
  final void Function(Subforum, Thread) onBuka;
  final VoidCallback onJelajahBeranda;
  final InteraksiFeedService? interaksi;

  const TersimpanTab({
    super.key,
    required this.daftarTersimpan,
    required this.onBuka,
    required this.onJelajahBeranda,
    this.interaksi,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
    if (daftarTersimpan.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _KotakKosong(
            ikon: Icons.bookmark_border_rounded,
            judul: 'Belum ada thread tersimpan',
            deskripsi:
                'Klik ikon bookmark di thread mana pun untuk menyimpannya di sini.',
            labelAksi: 'Kembali ke Beranda',
            onAksi: onJelajahBeranda,
          ),
        ],
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 92),
      children: [
        Text(
          'Tersimpan (${daftarTersimpan.length})',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
            color: c.teksUtama,
          ),
        ),
        const SizedBox(height: 14),
        for (final item in daftarTersimpan)
          KartuThread(
            thread: item.thread,
            namaSubforum: item.subforum.nama,
            tampilkanBadgeHt: interaksi?.apakahHotThread(item.thread) ?? false,
            jumlahCendol: interaksi?.totalCendol(item.thread),
            jumlahBata: interaksi?.totalBata(item.thread) ?? 0,
            aktifCendol: interaksi?.sudahCendol(item.thread.id) ?? false,
            aktifBata: interaksi?.sudahBata(item.thread.id) ?? false,
            tersimpan: interaksi?.sudahDisimpan(item.thread.id) ?? true,
            onCendol: interaksi == null
                ? null
                : () => interaksi!.toggleCendol(item.thread),
            onBata: interaksi == null
                ? null
                : () => interaksi!.toggleBata(item.thread),
            onBookmark: interaksi == null
                ? null
                : () => interaksi!.toggleBookmark(item.thread),
            onKomentar: () => onBuka(item.subforum, item.thread),
            onTap: () => onBuka(item.subforum, item.thread),
          ),
      ],
    );
  }
}

/// Item notifikasi sederhana untuk tampilan tab Notifikasi / Pesan.
class InfoNotifikasi {
  final String id;
  final String judul;
  final String pesan;
  final String waktu;
  final IconData ikon;
  final Color warnaIkon;
  bool belumDibaca;

  InfoNotifikasi({
    required this.id,
    required this.judul,
    required this.pesan,
    required this.waktu,
    required this.ikon,
    required this.warnaIkon,
    this.belumDibaca = true,
  });
}

/// Tab Notifikasi & Pesan dengan indikator belum dibaca (unread).
class NotifikasiTab extends StatelessWidget {
  final List<InfoNotifikasi> daftarNotifikasi;
  final VoidCallback onTandaiSemuaDibaca;
  final ValueChanged<InfoNotifikasi> onBukaNotifikasi;

  const NotifikasiTab({
    super.key,
    required this.daftarNotifikasi,
    required this.onTandaiSemuaDibaca,
    required this.onBukaNotifikasi,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
    final jumlahUnread =
        daftarNotifikasi.where((n) => n.belumDibaca).length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 92),
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Notifikasi',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.3,
                      color: c.teksUtama,
                    ),
                  ),
                  Text(
                    jumlahUnread > 0
                        ? '$jumlahUnread belum dibaca'
                        : 'Semua sudah dibaca',
                    style: TextStyle(fontSize: 13, color: c.teksSekunder),
                  ),
                ],
              ),
            ),
            if (jumlahUnread > 0)
              TextButton(
                onPressed: onTandaiSemuaDibaca,
                child: const Text('Tandai semua dibaca'),
              ),
          ],
        ),
        const SizedBox(height: 12),
        if (daftarNotifikasi.isEmpty)
          const _KotakKosong(
            ikon: Icons.notifications_none_rounded,
            judul: 'Belum ada notifikasi',
            deskripsi:
                'Balasan, quote komentar, dan kiriman Cendol akan muncul di sini.',
          )
        else
          Container(
            decoration: dekorasiKartu(context),
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                for (var i = 0; i < daftarNotifikasi.length; i++) ...[
                  if (i > 0) Divider(color: c.garis),
                  _BarisNotifikasi(
                    item: daftarNotifikasi[i],
                    onTap: () => onBukaNotifikasi(daftarNotifikasi[i]),
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }
}

class _BarisNotifikasi extends StatelessWidget {
  final InfoNotifikasi item;
  final VoidCallback onTap;

  const _BarisNotifikasi({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
    return Material(
      color: item.belumDibaca
          ? c.primer.withAlpha(context.modeGelap ? 22 : 10)
          : Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Icon(item.ikon, color: item.warnaIkon, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.judul,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: item.belumDibaca
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                              color: c.teksUtama,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          item.waktu,
                          style: TextStyle(fontSize: 11, color: c.teksSekunder),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.pesan,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12.5, color: c.teksSekunder),
                    ),
                  ],
                ),
              ),
              if (item.belumDibaca)
                Container(
                  width: 7,
                  height: 7,
                  margin: const EdgeInsets.only(left: 10, top: 6),
                  decoration: BoxDecoration(
                    color: c.primer,
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _KotakKosong extends StatelessWidget {
  final IconData ikon;
  final String judul;
  final String deskripsi;
  final String? labelAksi;
  final VoidCallback? onAksi;

  const _KotakKosong({
    required this.ikon,
    required this.judul,
    required this.deskripsi,
    this.labelAksi,
    this.onAksi,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
      decoration: dekorasiKartu(context),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(ikon, size: 34, color: c.teksSekunder),
          const SizedBox(height: 12),
          Text(
            judul,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w600,
              color: c.teksUtama,
            ),
          ),
          const SizedBox(height: 4),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 340),
            child: Text(
              deskripsi,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: c.teksSekunder,
                height: 1.45,
              ),
            ),
          ),
          if (labelAksi != null && onAksi != null) ...[
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: onAksi,
              child: Text(labelAksi!),
            ),
          ],
        ],
      ),
    );
  }
}
