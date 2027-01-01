// ============================================================
// FILE: test/widgets/kartu_balasan_test.dart
// ============================================================

import 'package:flutter_test/flutter_test.dart';
import 'package:redesign_kaskus/models/balasan.dart';
import 'package:redesign_kaskus/models/pengguna.dart';
import 'package:redesign_kaskus/widgets/kartu_balasan.dart';

import '../bantu_uji.dart';

void main() {
  final febiano = Member(id: 'u1', username: 'febiano', email: 'febiano@example.com');
  final siti = MemberPlus(id: 'u2', username: 'siti', email: 'siti@example.com');

  testWidgets('menampilkan penulis, peran, isi, dan jumlah cendol',
      (tester) async {
    final balasan = Balasan(
      id: 'b1',
      penulis: siti,
      isi: 'Barang masih bagus',
      jumlahCendol: 3,
    );

    await tester.pumpWidget(bungkusWidget(KartuBalasan(balasan: balasan)));

    expect(find.text('siti'), findsOneWidget);
    expect(find.text('Member Plus'), findsOneWidget);
    expect(find.text('Barang masih bagus'), findsOneWidget);
    expect(find.text('Cendol 3'), findsOneWidget);
  });

  testWidgets('menampilkan kutipan jika membalas balasan lain', (tester) async {
    final asli = Balasan(id: 'b1', penulis: siti, isi: 'halo semua');
    final balasan = Balasan(
      id: 'b2',
      penulis: febiano,
      isi: 'setuju',
      balasanDikutip: asli,
    );

    await tester.pumpWidget(bungkusWidget(KartuBalasan(balasan: balasan)));

    expect(find.textContaining('siti: halo semua'), findsOneWidget);
    expect(find.text('setuju'), findsOneWidget);
  });

  testWidgets('memanggil onCendol dan onKutip saat tombol ditekan',
      (tester) async {
    var cendol = 0;
    var kutip = 0;
    final balasan = Balasan(id: 'b1', penulis: siti, isi: 'isi');

    await tester.pumpWidget(
      bungkusWidget(
        KartuBalasan(
          balasan: balasan,
          onCendol: () => cendol++,
          onKutip: () => kutip++,
        ),
      ),
    );
    await tester.tap(find.text('Cendol 0'));
    await tester.tap(find.text('Kutip'));

    expect(cendol, 1);
    expect(kutip, 1);
  });

  testWidgets('tombol kutip tidak tampil jika onKutip kosong', (tester) async {
    final balasan = Balasan(id: 'b1', penulis: siti, isi: 'isi');

    await tester.pumpWidget(bungkusWidget(KartuBalasan(balasan: balasan)));

    expect(find.text('Kutip'), findsNothing);
  });
}
