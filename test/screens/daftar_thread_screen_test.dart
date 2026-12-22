// ============================================================
// FILE: test/screens/daftar_thread_screen_test.dart
// ============================================================

import 'package:flutter_test/flutter_test.dart';
import 'package:redesign_kaskus/models/subforum.dart';
import 'package:redesign_kaskus/screens/daftar_thread_screen.dart';

import '../bantu_uji.dart';

void main() {
  testWidgets('menampilkan thread dan nama moderator', (tester) async {
    layarBesar(tester);
    final d = DataUji();

    await tester.pumpWidget(
      bungkusLayar(DaftarThreadScreen(service: d.service, subforum: d.forum)),
    );

    expect(find.text('Jual kamera bekas'), findsOneWidget);
    expect(find.text('Moderator: mod'), findsOneWidget);
  });

  testWidgets('aturan subforum bisa dibuka', (tester) async {
    layarBesar(tester);
    final d = DataUji();

    await tester.pumpWidget(
      bungkusLayar(DaftarThreadScreen(service: d.service, subforum: d.forum)),
    );
    await tester.tap(find.text('Aturan subforum (1)'));
    await tester.pumpAndSettle();

    expect(find.text('Wajib foto asli'), findsOneWidget);
  });

  testWidgets('subforum tanpa thread menampilkan pesan kosong', (tester) async {
    layarBesar(tester);
    final d = DataUji();
    final kosong = Subforum(id: 's9', nama: 'Kosong', deskripsi: 'Belum ada');

    await tester.pumpWidget(
      bungkusLayar(DaftarThreadScreen(service: d.service, subforum: kosong)),
    );

    expect(find.text('Belum ada thread di subforum ini.'), findsOneWidget);
  });

  testWidgets('tombol buat thread membuka formulir', (tester) async {
    layarBesar(tester);
    final d = DataUji();

    await tester.pumpWidget(
      bungkusLayar(DaftarThreadScreen(service: d.service, subforum: d.forum)),
    );
    await tester.tap(find.text('Buat thread'));
    await tester.pumpAndSettle();

    expect(find.text('Terbitkan thread'), findsOneWidget);
  });
}
