// ============================================================
// FILE: test/widgets/kartu_thread_test.dart
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:redesign_kaskus/models/balasan.dart';
import 'package:redesign_kaskus/models/pengguna.dart';
import 'package:redesign_kaskus/models/thread.dart';
import 'package:redesign_kaskus/widgets/kartu_thread.dart';

import '../bantu_uji.dart';

void main() {
  final febiano = Member(id: 'u1', username: 'febiano', email: 'febiano@example.com');

  testWidgets('thread jual beli menampilkan harga dan ikon jual beli',
      (tester) async {
    final thread = ThreadJualBeli(
      id: 't1',
      judul: 'Jual kamera',
      penulis: febiano,
      subforumId: 's1',
      harga: 1500000,
      lokasi: 'Tegal',
      kondisi: KondisiBarang.bekas,
    );

    await tester.pumpWidget(bungkusWidget(KartuThread(thread: thread)));

    expect(find.text('Jual kamera'), findsOneWidget);
    expect(find.textContaining('Rp1.500.000'), findsOneWidget);
    expect(find.byIcon(Icons.sell_outlined), findsOneWidget);
  });

  testWidgets('thread diskusi memakai ikon forum', (tester) async {
    final thread = ThreadDiskusi(
      id: 't2',
      judul: 'Ngobrol santai',
      penulis: febiano,
      subforumId: 's1',
      topik: 'Umum',
    );

    await tester.pumpWidget(bungkusWidget(KartuThread(thread: thread)));

    expect(find.byIcon(Icons.forum_outlined), findsOneWidget);
    expect(find.textContaining('topik: Umum'), findsOneWidget);
  });

  testWidgets('thread video memakai ikon video dan menampilkan durasi',
      (tester) async {
    final thread = ThreadVideo(
      id: 't3',
      judul: 'Tutorial',
      penulis: febiano,
      subforumId: 's1',
      urlVideo: 'https://contoh.com/v',
      durasiDetik: 125,
    );

    await tester.pumpWidget(bungkusWidget(KartuThread(thread: thread)));

    expect(find.byIcon(Icons.play_circle_outline), findsOneWidget);
    expect(find.textContaining('02:05'), findsOneWidget);
  });

  testWidgets('menampilkan jumlah balasan', (tester) async {
    final thread = ThreadDiskusi(
      id: 't4',
      judul: 'Rame',
      penulis: febiano,
      subforumId: 's1',
      topik: 'Umum',
    );
    thread.tambahBalasan(Balasan(id: 'b1', penulis: febiano, isi: 'satu'));
    thread.tambahBalasan(Balasan(id: 'b2', penulis: febiano, isi: 'dua'));

    await tester.pumpWidget(bungkusWidget(KartuThread(thread: thread)));

    expect(find.text('2'), findsOneWidget);
  });

  testWidgets('memanggil onTap saat kartu ditekan', (tester) async {
    var ditekan = false;
    final thread = ThreadDiskusi(
      id: 't5',
      judul: 'Tekan aku',
      penulis: febiano,
      subforumId: 's1',
      topik: 'Umum',
    );

    await tester.pumpWidget(
      bungkusWidget(KartuThread(thread: thread, onTap: () => ditekan = true)),
    );
    await tester.tap(find.text('Tekan aku'));

    expect(ditekan, isTrue);
  });
}
