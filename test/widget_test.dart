// ============================================================
// FILE: test/widget_test.dart
// Menggantikan tes bawaan Flutter (tes counter) yang tidak berlaku lagi.
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:redesign_kaskus/main.dart';
import 'package:redesign_kaskus/services/forum_service.dart';

import 'bantu_uji.dart';

void main() {
  testWidgets('Aplikasi dapat dibangun dan menampilkan daftar subforum',
      (tester) async {
    layarBesar(tester);
    final service = ForumService.contoh();

    await tester.pumpWidget(KaskusApp(service: service));

    expect(find.text('Kaskus Redesign'), findsOneWidget);
    await tester.tap(find.text('Kategori'));
    await tester.pumpAndSettle();
    expect(find.text('Obrolan Umum'), findsOneWidget);
    expect(find.text('Jual Beli'), findsOneWidget);
    expect(find.text('Video dan Hiburan'), findsOneWidget);
  });

  testWidgets('Alur lengkap: subforum, thread, lalu balas', (tester) async {
    layarBesar(tester);
    final d = DataUji();

    await tester.pumpWidget(KaskusApp(service: d.service));
    await tester.tap(find.text('Kategori'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Jual Beli'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Jual kamera bekas'));
    await tester.pumpAndSettle();

    expect(find.text('Harga: Rp4.500.000'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Masih ada?');
    await tester.tap(find.byTooltip('Kirim balasan'));
    await tester.pump();

    expect(find.text('Masih ada?'), findsOneWidget);
    expect(d.thread.jumlahBalasan, 2);
  });
}
