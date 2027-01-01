// ============================================================
// FILE: test/bantu_uji.dart
// Fungsi dan data bantu untuk semua widget test.
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:redesign_kaskus/models/aturan.dart';
import 'package:redesign_kaskus/models/balasan.dart';
import 'package:redesign_kaskus/models/pengguna.dart';
import 'package:redesign_kaskus/models/subforum.dart';
import 'package:redesign_kaskus/models/thread.dart';
import 'package:redesign_kaskus/services/forum_service.dart';
import 'package:redesign_kaskus/tema.dart';

/// Data kecil yang pasti sama di setiap pengujian.
class DataUji {
  final Member budi = Member(
    id: 'u1',
    username: 'budi',
    email: 'budi@contoh.com',
  );
  final MemberPlus siti = MemberPlus(
    id: 'u2',
    username: 'siti',
    email: 'siti@contoh.com',
  );
  final Moderator mod = Moderator(
    id: 'u3',
    username: 'mod',
    email: 'mod@contoh.com',
  );
  final Admin admin = Admin(
    id: 'u4',
    username: 'admin',
    email: 'admin@contoh.com',
  );

  late final Subforum forum;
  late final ThreadJualBeli thread;
  late final Balasan balasanSiti;
  late final ForumService service;

  DataUji() {
    forum = Subforum(
      id: 's1',
      nama: 'Jual Beli',
      deskripsi: 'Tempat jual beli barang',
      daftarAturan: const [
        Aturan(nama: 'Wajib foto asli', deskripsi: 'Gunakan foto sendiri.'),
      ],
    );
    thread = ThreadJualBeli(
      id: 't1',
      judul: 'Jual kamera bekas',
      penulis: siti,
      subforumId: 's1',
      harga: 4500000,
      lokasi: 'Tegal',
      kondisi: KondisiBarang.bekas,
    );
    balasanSiti = Balasan(
      id: 'b1',
      penulis: siti,
      isi: 'Barang masih bergaransi',
    );

    forum.tambahModerator(mod);
    thread.tambahBalasan(balasanSiti);
    forum.tambahThread(thread);

    service = ForumService(
      pengguna: [budi, siti, mod, admin],
      subforum: [forum],
      penggunaAktif: budi,
    );
  }
}

/// Membungkus sebuah widget kecil dengan MaterialApp dan Scaffold.
Widget bungkusWidget(Widget anak) {
  return MaterialApp(theme: buatTema(), home: Scaffold(body: anak));
}

/// Membungkus sebuah halaman penuh dengan MaterialApp.
Widget bungkusLayar(Widget layar) {
  return MaterialApp(theme: buatTema(), home: layar);
}

/// Memperbesar layar uji supaya seluruh isi halaman terlihat tanpa scroll.
void layarBesar(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 1800);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
}
