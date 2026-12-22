// ============================================================
// FILE: lib/services/data_contoh.dart
// ============================================================

import '../models/aturan.dart';
import '../models/balasan.dart';
import '../models/pengguna.dart';
import '../models/subforum.dart';
import '../models/thread.dart';

/// Kumpulan pengguna dan subforum hasil pembuatan data contoh.
class DataForum {
  final List<Pengguna> pengguna;
  final List<Subforum> subforum;

  const DataForum({required this.pengguna, required this.subforum});
}

/// Data palsu supaya tampilan bisa dikerjakan tanpa server.
class DataContoh {
  DataContoh._();

  static DataForum buat() {
    final Febiano = Member(
      id: 'u1',
      username: 'Febiano',
      email: 'febiano@example.com',
      reputasiAwal: 12,
    );
    final siti = MemberPlus(
      id: 'u2',
      username: 'siti_plus',
      email: 'siti@contoh.com',
      reputasiAwal: 85,
    );
    final mod = Moderator(
      id: 'u3',
      username: 'mod_fjb',
      email: 'mod@contoh.com',
      reputasiAwal: 300,
    );
    final admin = Admin(
      id: 'u4',
      username: 'admin_forum',
      email: 'admin@contoh.com',
      reputasiAwal: 999,
    );

    final obrolan = Subforum(
      id: 'obrolan',
      nama: 'Obrolan Umum',
      deskripsi: 'Ngobrol santai tentang apa saja',
      daftarAturan: const [
        Aturan(
          nama: 'Sopan dan saling menghargai',
          deskripsi: 'Dilarang menyerang pengguna lain.',
        ),
      ],
    );
    final fjb = Subforum(
      id: 'fjb',
      nama: 'Jual Beli',
      deskripsi: 'Tempat jual beli barang',
      daftarAturan: const [
        Aturan(
          nama: 'Foto barang asli',
          deskripsi: 'Gunakan foto milik sendiri.',
        ),
        Aturan(
          nama: 'Penjual terverifikasi',
          deskripsi: 'Penjual wajib memverifikasi akunnya.',
          wajibVerifikasi: true,
        ),
      ],
    );
    final video = Subforum(
      id: 'video',
      nama: 'Video dan Hiburan',
      deskripsi: 'Berbagi video menarik',
    );

    obrolan.tambahModerator(mod);
    fjb.tambahModerator(mod);

    // --- Thread di Obrolan Umum ---
    final t1 = ThreadDiskusi(
      id: 't1',
      judul: 'Forum apa yang masih kalian pakai?',
      penulis: Febiano,
      subforumId: 'obrolan',
      topik: 'Teknologi',
      waktuBuat: DateTime(2026, 12, 18, 9, 30),
    );
    final b1 = Balasan(
      id: 'b1',
      penulis: siti,
      isi: 'Masih sering buka forum komunitas hobi.',
      waktu: DateTime(2026, 12, 18, 10, 5),
      jumlahCendol: 2,
    );
    final b2 = Balasan(
      id: 'b2',
      penulis: Febiano,
      isi: 'Sama, tapi tampilannya terasa jadul.',
      waktu: DateTime(2026, 12, 18, 10, 20),
      balasanDikutip: b1,
    );
    t1.tambahBalasan(b1);
    t1.tambahBalasan(b2);
    obrolan.tambahThread(t1);

    // --- Thread di Jual Beli ---
    final t2 = ThreadJualBeli(
      id: 't2',
      judul: 'Jual kamera mirrorless bekas',
      penulis: siti,
      subforumId: 'fjb',
      harga: 4500000,
      lokasi: 'Tegal',
      kondisi: KondisiBarang.bekas,
      waktuBuat: DateTime(2026, 12, 19, 14, 0),
    );
    t2.tambahBalasan(
      Balasan(
        id: 'b3',
        penulis: Febiano,
        isi: 'Masih ada? Bisa COD?',
        waktu: DateTime(2026, 12, 19, 15, 10),
      ),
    );
    final t3 = ThreadJualBeli(
      id: 't3',
      judul: 'Keyboard mekanik baru segel',
      penulis: Febiano,
      subforumId: 'fjb',
      harga: 650000,
      lokasi: 'Semarang',
      waktuBuat: DateTime(2026, 12, 20, 8, 15),
    );
    fjb.tambahThread(t2);
    fjb.tambahThread(t3);

    // --- Thread di Video dan Hiburan ---
    final t4 = ThreadVideo(
      id: 't4',
      judul: 'Tutorial Flutter untuk pemula',
      penulis: admin,
      subforumId: 'video',
      urlVideo: 'https://contoh.com/video/flutter',
      durasiDetik: 754,
      waktuBuat: DateTime(2026, 12, 20, 19, 45),
    );
    video.tambahThread(t4);

    return DataForum(
      pengguna: [Febiano, siti, mod, admin],
      subforum: [obrolan, fjb, video],
    );
  }
}
