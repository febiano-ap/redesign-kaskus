// ============================================================
// FILE: test/screens/profil_screen_test.dart
// ============================================================

import 'package:flutter_test/flutter_test.dart';
import 'package:redesign_kaskus/screens/profil_screen.dart';

import '../bantu_uji.dart';

void main() {
  testWidgets('menampilkan data dan reputasi pengguna aktif', (tester) async {
    layarBesar(tester);
    final d = DataUji();

    await tester.pumpWidget(bungkusLayar(ProfilScreen(service: d.service)));

    expect(find.text('budi@contoh.com'), findsOneWidget);
    expect(find.text('Reputasi: 0'), findsOneWidget);
    expect(find.text('Keistimewaan Member Plus'), findsNothing);
  });

  testWidgets('Member Plus menampilkan batas inbox dan kuota cendol',
      (tester) async {
    layarBesar(tester);
    final d = DataUji();
    d.service.gantiPengguna(d.siti);

    await tester.pumpWidget(bungkusLayar(ProfilScreen(service: d.service)));

    expect(find.text('Batas inbox: 500 pesan'), findsOneWidget);
    expect(
      find.text('Sisa kuota cendol hari ini: 3 dari 3'),
      findsOneWidget,
    );
    expect(find.text('Jeda sundul: 3 jam'), findsOneWidget);
  });

  testWidgets('tombol reset mengembalikan kuota cendol', (tester) async {
    layarBesar(tester);
    final d = DataUji();
    d.service.gantiPengguna(d.siti);
    d.siti.kirimCendol(d.budi);

    await tester.pumpWidget(bungkusLayar(ProfilScreen(service: d.service)));
    expect(
      find.text('Sisa kuota cendol hari ini: 2 dari 3'),
      findsOneWidget,
    );

    await tester.tap(find.text('Reset kuota harian (demo)'));
    await tester.pump();

    expect(
      find.text('Sisa kuota cendol hari ini: 3 dari 3'),
      findsOneWidget,
    );
  });

  testWidgets('moderator menampilkan subforum yang diampu', (tester) async {
    layarBesar(tester);
    final d = DataUji();
    d.service.gantiPengguna(d.mod);

    await tester.pumpWidget(bungkusLayar(ProfilScreen(service: d.service)));

    expect(find.text('Subforum diampu: s1'), findsOneWidget);
  });

  testWidgets('mengetuk pengguna lain mengganti pengguna aktif',
      (tester) async {
    layarBesar(tester);
    final d = DataUji();

    await tester.pumpWidget(bungkusLayar(ProfilScreen(service: d.service)));
    await tester.tap(find.byTooltip('Ganti pengguna'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('admin'));
    await tester.pumpAndSettle();

    expect(d.service.penggunaAktif, d.admin);
    expect(find.text('admin@contoh.com'), findsOneWidget);
  });
}
