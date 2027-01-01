// ============================================================
// FILE: test/screens/detail_thread_screen_test.dart
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:redesign_kaskus/main.dart';
import 'package:redesign_kaskus/models/balasan.dart';
import 'package:redesign_kaskus/screens/detail_thread_screen.dart';

import '../bantu_uji.dart';

Future<void> bukaDetail(WidgetTester tester, DataUji d) async {
  layarBesar(tester);
  await tester.pumpWidget(
    bungkusLayar(
      DetailThreadScreen(
        service: d.service,
        subforum: d.forum,
        thread: d.thread,
      ),
    ),
  );
}

void main() {
  testWidgets('menampilkan detail thread jual beli dan balasannya',
      (tester) async {
    final d = DataUji();
    await bukaDetail(tester, d);

    expect(find.text('Jual kamera bekas'), findsOneWidget);
    expect(find.text('Harga: Rp4.500.000'), findsOneWidget);
    expect(find.text('Lokasi: Tegal'), findsOneWidget);
    expect(find.text('Kondisi: Bekas'), findsOneWidget);
    expect(find.text('Balasan (1)'), findsOneWidget);
    expect(find.text('Barang masih bergaransi'), findsOneWidget);
  });

  testWidgets('bisa mengirim balasan baru', (tester) async {
    final d = DataUji();
    await bukaDetail(tester, d);

    await tester.enterText(find.byType(TextField), 'Masih ada?');
    await tester.tap(find.byTooltip('Kirim balasan'));
    await tester.pump();

    expect(find.text('Masih ada?'), findsOneWidget);
    expect(find.text('Balasan (2)'), findsOneWidget);
    expect(d.thread.jumlahBalasan, 2);
  });

  testWidgets('balasan kosong ditolak dengan pesan', (tester) async {
    final d = DataUji();
    await bukaDetail(tester, d);

    await tester.tap(find.byTooltip('Kirim balasan'));
    await tester.pump();

    expect(find.text('Tulis isi balasan dulu.'), findsOneWidget);
    expect(d.thread.jumlahBalasan, 1);
  });

  testWidgets('memberi cendol menambah cendol dan reputasi penulis',
      (tester) async {
    final d = DataUji();
    await bukaDetail(tester, d);

    await tester.tap(find.text('Cendol 0'));
    await tester.pump();

    expect(find.text('Cendol 1'), findsOneWidget);
    expect(find.text('Cendol terkirim.'), findsOneWidget);
    expect(d.siti.reputasi, 1);
  });

  testWidgets('tidak bisa memberi cendol ke balasan sendiri', (tester) async {
    final d = DataUji();
    d.service.gantiPengguna(d.siti);
    await bukaDetail(tester, d);

    await tester.tap(find.text('Cendol 0'));
    await tester.pump();

    expect(
      find.text('Tidak bisa memberi cendol ke balasan sendiri.'),
      findsOneWidget,
    );
    expect(find.text('Cendol 0'), findsOneWidget);
  });

  testWidgets('Member Plus dibatasi kuota cendol harian', (tester) async {
    final d = DataUji();
    d.thread.tambahBalasan(
      Balasan(id: 'b2', penulis: d.budi, isi: 'Masih ada gan?'),
    );
    d.service.gantiPengguna(d.siti);
    await bukaDetail(tester, d);

    // Balasan milik budi ada di urutan terakhir.
    for (var i = 0; i < 3; i++) {
      await tester.tap(find.byIcon(Icons.favorite_border).last);
      await tester.pump();
    }
    expect(find.text('Cendol 3'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.favorite_border).last);
    await tester.pump();

    expect(find.text('Kuota cendol harian habis.'), findsOneWidget);
    expect(find.text('Cendol 3'), findsOneWidget);
  });

  testWidgets('kutip balasan lalu kirim membawa kutipan', (tester) async {
    final d = DataUji();
    await bukaDetail(tester, d);

    await tester.tap(find.text('Kutip'));
    await tester.pump();
    expect(find.text('Mengutip siti'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Setuju');
    await tester.tap(find.byTooltip('Kirim balasan'));
    await tester.pump();

    expect(d.thread.balasan.last.balasanDikutip, d.balasanSiti);
    expect(find.text('Mengutip siti'), findsNothing);
  });

  testWidgets('tombol hapus hanya muncul untuk yang berhak', (tester) async {
    // Member biasa yang bukan pemilik.
    final a = DataUji();
    await bukaDetail(tester, a);
    expect(find.byTooltip('Hapus thread'), findsNothing);

    // Pemilik thread.
    final b = DataUji();
    b.service.gantiPengguna(b.siti);
    await bukaDetail(tester, b);
    expect(find.byTooltip('Hapus thread'), findsOneWidget);
  });

  testWidgets('admin bisa menghapus thread lalu kembali ke daftar',
      (tester) async {
    layarBesar(tester);
    final d = DataUji();
    d.service.gantiPengguna(d.admin);

    await tester.pumpWidget(KaskusApp(service: d.service));
    await tester.tap(find.text('Kategori'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Jual Beli'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Jual kamera bekas'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Hapus thread'));
    await tester.pumpAndSettle();

    expect(d.forum.jumlahThread, 0);
    expect(find.text('Belum ada thread di subforum ini.'), findsOneWidget);
  });
}
