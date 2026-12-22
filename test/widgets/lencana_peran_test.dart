// ============================================================
// FILE: test/widgets/lencana_peran_test.dart
// ============================================================

import 'package:flutter_test/flutter_test.dart';
import 'package:redesign_kaskus/models/pengguna.dart';
import 'package:redesign_kaskus/widgets/lencana_peran.dart';

import '../bantu_uji.dart';

void main() {
  testWidgets('menampilkan label peran sesuai jenis pengguna', (tester) async {
    final daftar = <Pengguna>[
      Member(id: 'a', username: 'a', email: 'a@contoh.com'),
      MemberPlus(id: 'b', username: 'b', email: 'b@contoh.com'),
      Moderator(id: 'c', username: 'c', email: 'c@contoh.com'),
      Admin(id: 'd', username: 'd', email: 'd@contoh.com'),
    ];

    for (final pengguna in daftar) {
      await tester.pumpWidget(bungkusWidget(LencanaPeran(pengguna: pengguna)));
      expect(find.text(pengguna.labelPeran()), findsOneWidget);
    }
  });
}
