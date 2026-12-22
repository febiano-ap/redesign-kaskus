// ============================================================
// FILE: test/screens/buat_thread_screen_test.dart
// ============================================================

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:redesign_kaskus/models/thread.dart';
import 'package:redesign_kaskus/screens/daftar_thread_screen.dart';

import '../bantu_uji.dart';

/// Membuka formulir lewat tombol "Buat thread" di daftar thread.
Future<void> bukaFormulir(WidgetTester tester, DataUji d) async {
  layarBesar(tester);
  await tester.pumpWidget(
    bungkusLayar(DaftarThreadScreen(service: d.service, subforum: d.forum)),
  );
  await tester.tap(find.text('Buat thread'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('judul dan topik kosong menampilkan pesan validasi',
      (tester) async {
    final d = DataUji();
    await bukaFormulir(tester, d);

    await tester.tap(find.text('Terbitkan thread'));
    await tester.pump();

    expect(find.text('Judul wajib diisi'), findsOneWidget);
    expect(find.text('Topik wajib diisi'), findsOneWidget);
    expect(d.forum.jumlahThread, 1);
  });

  testWidgets('berhasil membuat thread diskusi dengan isi pertama',
      (tester) async {
    final d = DataUji();
    await bukaFormulir(tester, d);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Judul'),
      'Thread baru',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Topik'),
      'Teknologi',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Isi pertama (opsional)'),
      'Halo semua',
    );
    await tester.tap(find.text('Terbitkan thread'));
    await tester.pumpAndSettle();

    expect(find.text('Thread baru'), findsOneWidget);
    expect(d.forum.jumlahThread, 2);
    final baru = d.forum.daftarThread.last;
    expect(baru, isA<ThreadDiskusi>());
    expect(baru.penulis, d.budi);
    expect(baru.jumlahBalasan, 1);
  });

  testWidgets('berhasil membuat thread jual beli', (tester) async {
    final d = DataUji();
    await bukaFormulir(tester, d);

    await tester.tap(find.text('Jual Beli'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Judul'),
      'Keyboard baru',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Harga (Rp)'),
      '650000',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Lokasi'),
      'Semarang',
    );
    await tester.tap(find.text('Terbitkan thread'));
    await tester.pumpAndSettle();

    expect(find.text('Keyboard baru'), findsOneWidget);
    expect(find.textContaining('Rp650.000'), findsOneWidget);
    expect(
      d.forum.daftarThread.last,
      isA<ThreadJualBeli>().having((t) => t.harga, 'harga', 650000),
    );
  });

  testWidgets('harga bukan angka ditolak', (tester) async {
    final d = DataUji();
    await bukaFormulir(tester, d);

    await tester.tap(find.text('Jual Beli'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Harga (Rp)'),
      'abc',
    );
    await tester.tap(find.text('Terbitkan thread'));
    await tester.pump();

    expect(find.text('Harga harus berupa angka'), findsOneWidget);
  });

  testWidgets('berhasil membuat thread video', (tester) async {
    final d = DataUji();
    await bukaFormulir(tester, d);

    await tester.tap(find.text('Video'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Judul'),
      'Video baru',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'URL video'),
      'https://contoh.com/v',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Durasi (detik)'),
      '90',
    );
    await tester.tap(find.text('Terbitkan thread'));
    await tester.pumpAndSettle();

    expect(find.text('Video baru'), findsOneWidget);
    expect(
      d.forum.daftarThread.last,
      isA<ThreadVideo>().having((t) => t.durasiTeks, 'durasi', '01:30'),
    );
  });
}
