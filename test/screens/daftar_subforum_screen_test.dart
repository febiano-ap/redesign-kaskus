// ============================================================
// FILE: test/screens/daftar_subforum_screen_test.dart
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:redesign_kaskus/screens/daftar_subforum_screen.dart';
import 'package:redesign_kaskus/services/forum_service.dart';

import '../bantu_uji.dart';

void main() {
  testWidgets('tab Kategori menampilkan semua subforum', (tester) async {
    layarBesar(tester);
    final service = ForumService.contoh();

    await tester.pumpWidget(
      bungkusLayar(DaftarSubforumScreen(service: service)),
    );

    expect(find.text('Kaskus Redesign'), findsOneWidget);
    await tester.tap(find.text('Kategori'));
    await tester.pumpAndSettle();
    for (final subforum in service.daftarSubforum) {
      expect(find.text(subforum.nama), findsOneWidget);
    }
  });

  testWidgets('mengetuk subforum membuka daftar thread-nya', (tester) async {
    layarBesar(tester);
    final d = DataUji();

    await tester.pumpWidget(
      bungkusLayar(DaftarSubforumScreen(service: d.service)),
    );
    await tester.tap(find.text('Kategori'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Jual Beli'));
    await tester.pumpAndSettle();

    expect(find.text('Jual kamera bekas'), findsOneWidget);
  });

  testWidgets('tab Profil membuka halaman profil', (tester) async {
    layarBesar(tester);
    final d = DataUji();

    await tester.pumpWidget(
      bungkusLayar(DaftarSubforumScreen(service: d.service)),
    );
    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();

    expect(find.text('Profil'), findsNWidgets(2));
    expect(find.text('budi@contoh.com'), findsOneWidget);
  });

  testWidgets('jumlah thread di daftar ikut bertambah setelah membuat thread',
      (tester) async {
    layarBesar(tester);
    final d = DataUji();

    await tester.pumpWidget(
      bungkusLayar(DaftarSubforumScreen(service: d.service)),
    );
    await tester.tap(find.text('Kategori'));
    await tester.pumpAndSettle();
    expect(find.text('1 thread'), findsOneWidget);

    await tester.tap(find.text('Jual Beli'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Buat thread'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextFormField, 'Judul'), 'Baru');
    await tester.enterText(find.widgetWithText(TextFormField, 'Topik'), 'Umum');
    await tester.tap(find.text('Terbitkan thread'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(find.text('2 thread'), findsOneWidget);
  });
}
