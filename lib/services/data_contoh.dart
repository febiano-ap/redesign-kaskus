// ============================================================
// FILE: lib/services/data_contoh.dart
// Data contoh khas komunitas Kaskus (Agan, HT, SFTH, FJB, Cendol, COD)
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

/// Data contoh lokal bergaya komunitas Kaskus supaya tampilan bisa diuji tanpa server.
class DataContoh {
  DataContoh._();

  static DataForum buat() {
    final febiano = Member(
      id: 'u1',
      username: 'febiano',
      email: 'febiano@gmail.com',
      reputasiAwal: 18,
    );
    final siti = MemberPlus(
      id: 'u2',
      username: 'sitirahma',
      email: 'sitirahma@gmail.com',
      reputasiAwal: 125,
    );
    final mod = Moderator(
      id: 'u3',
      username: 'bangrizky',
      email: 'rizkypratama@gmail.com',
      reputasiAwal: 420,
    );
    final admin = Admin(
      id: 'u4',
      username: 'omdika',
      email: 'andikakusuma@gmail.com',
      reputasiAwal: 999,
    );

    final obrolan = Subforum(
      id: 'obrolan',
      nama: 'Obrolan Umum',
      deskripsi: 'The Lounge tempat Agan diskusi santai soal teknologi dan keseharian',
      daftarAturan: const [
        Aturan(
          nama: 'Saling menghargai sesama Agan',
          deskripsi: 'Dilarang SARA, flaming, atau menyerang Kaskuser lain.',
        ),
        Aturan(
          nama: 'No junk dan komen satu kata',
          deskripsi: 'Biasakan baca thread sebelum nge-post agar diskusi berbobot.',
        ),
      ],
    );
    final sfth = Subforum(
      id: 'sfth',
      nama: 'SFTH & Horor',
      deskripsi: 'Stories From The Heart, kisah nyata, dan cerita misteri pilihan Agan',
      daftarAturan: const [
        Aturan(
          nama: 'Cantumkan sumber atau status cerita',
          deskripsi: 'Tulis dengan jelas apakah kisah nyata, pengalaman pribadi, atau fiksi.',
        ),
      ],
    );
    final fjb = Subforum(
      id: 'fjb',
      nama: 'Jual Beli',
      deskripsi: 'FJB Kaskus untuk jual beli gadget, hobi, COD, dan rekber aman',
      daftarAturan: const [
        Aturan(
          nama: 'Wajib foto barang asli',
          deskripsi: 'Sertakan foto unit asli beserta kondisi minus jika barang bekas.',
        ),
        Aturan(
          nama: 'Penjual terverifikasi & saran rekber',
          deskripsi: 'Utamakan COD atau gunakan rekber terpercaya untuk transaksi luar kota.',
          wajibVerifikasi: true,
        ),
      ],
    );
    final otomotif = Subforum(
      id: 'otomotif',
      nama: 'Otomotif',
      deskripsi: 'Bahas perawatan motor, mobil, modifikasi harian, dan touring Agan',
    );
    final video = Subforum(
      id: 'video',
      nama: 'Video dan Hiburan',
      deskripsi: 'Kumpulan review gadget, tutorial koding, dan tontonan seru Kaskuser',
    );

    obrolan.tambahModerator(mod);
    fjb.tambahModerator(mod);
    sfth.tambahModerator(mod);

    // --- Thread di Obrolan Umum ---
    final t1 = ThreadDiskusi(
      id: 't1',
      judul: 'Agan masih aktif nongkrong di forum mana selain Kaskus?',
      penulis: febiano,
      subforumId: 'obrolan',
      topik: 'Teknologi',
      waktuBuat: DateTime(2026, 12, 18, 9, 30),
    );
    final b1 = Balasan(
      id: 'b1',
      penulis: siti,
      isi: 'Jujur Gan, ane masih balik ke sini kalau cari review jujur barang FJB sama baca SFTH malam-malam. Komunitasnya lebih nyambung daripada medsos sebelah.',
      waktu: DateTime(2026, 12, 18, 10, 5),
      jumlahCendol: 6,
    );
    final b2 = Balasan(
      id: 'b2',
      penulis: febiano,
      isi: 'Setuju banget Gan! Apalagi kalau tampilannya dibikin lebih bersih dan enak dibaca di HP kayak gini, jadi betah mantengin HT tiap pagi.',
      waktu: DateTime(2026, 12, 18, 10, 20),
      balasanDikutip: b1,
      jumlahCendol: 3,
    );
    t1.tambahBalasan(b1);
    t1.tambahBalasan(b2);
    obrolan.tambahThread(t1);

    // --- Thread di SFTH & Horor ---
    final t5 = ThreadDiskusi(
      id: 't5',
      judul: '[SFTH] Shift Malam di Gudang Tua Pinggiran Pantura (Tamat)',
      penulis: siti,
      subforumId: 'sfth',
      topik: 'SFTH',
      waktuBuat: DateTime(2026, 12, 20, 21, 15),
    );
    final b4 = Balasan(
      id: 'b4',
      penulis: febiano,
      isi: 'Izin gelar tiker dulu Gan! Baru baca part 1 pas suara langkah di lorong belakang langsung merinding, lanjut terus jangan sampai kentang.',
      waktu: DateTime(2026, 12, 20, 21, 40),
      jumlahCendol: 5,
    );
    final b5 = Balasan(
      id: 'b5',
      penulis: mod,
      isi: 'Ceritanya rapi dan alurnya enak diikuti Gan, layak banget masuk HT minggu ini. Ditunggu index part selanjutnya.',
      waktu: DateTime(2026, 12, 20, 22, 10),
      balasanDikutip: b4,
      jumlahCendol: 4,
    );
    t5.tambahBalasan(b4);
    t5.tambahBalasan(b5);
    sfth.tambahThread(t5);

    // --- Thread di Jual Beli (FJB) ---
    final t2 = ThreadJualBeli(
      id: 't2',
      judul: '[FJB] Fujifilm X-T20 + Lensa Kit 15-45mm Mulus Fullset',
      penulis: siti,
      subforumId: 'fjb',
      harga: 4500000,
      lokasi: 'Tegal',
      kondisi: KondisiBarang.bekas,
      waktuBuat: DateTime(2026, 12, 19, 14, 0),
    );
    t2.tambahBalasan(Balasan(
      id: 'b3',
      penulis: febiano,
      isi: 'Bantu sundul Gan! Shutter count berapa nih? Bisa COD daerah Alun-Alun Tegal atau rekber?',
      waktu: DateTime(2026, 12, 19, 15, 10),
      jumlahCendol: 2,
    ));
    final t3 = ThreadJualBeli(
      id: 't3',
      judul: '[FJB] Keyboard Mekanik 75% Hot-Swap Gasket Mount Baru Segel',
      penulis: febiano,
      subforumId: 'fjb',
      harga: 650000,
      lokasi: 'Semarang',
      waktuBuat: DateTime(2026, 12, 20, 8, 15),
    );
    t3.tambahBalasan(Balasan(
      id: 'b6',
      penulis: mod,
      isi: 'Mantap Gan barangnya, switch linear atau tactile? Nego tipis boleh angkut sore ini.',
      waktu: DateTime(2026, 12, 20, 9, 0),
      jumlahCendol: 1,
    ));
    fjb.tambahThread(t2);
    fjb.tambahThread(t3);

    // --- Thread di Otomotif ---
    final t6 = ThreadDiskusi(
      id: 't6',
      judul: 'Rekomendasi Ban Tubeless Harian Anti Licin Buat Musim Hujan Gan',
      penulis: mod,
      subforumId: 'otomotif',
      topik: 'Otomotif',
      waktuBuat: DateTime(2026, 12, 19, 18, 20),
    );
    t6.tambahBalasan(Balasan(
      id: 'b7',
      penulis: siti,
      isi: 'Ane pakai kompon medium di matic 150cc udah setahun aman banget Gan, lewat marka jalan basah masih lengket.',
      waktu: DateTime(2026, 12, 19, 19, 5),
      jumlahCendol: 3,
    ));
    otomotif.tambahThread(t6);

    // --- Thread di Video dan Hiburan ---
    final t4 = ThreadVideo(
      id: 't4',
      judul: 'Bongkar & Rakit Ulang PC Hemat 5 Jutaan Buat Ngoding + Gaming 2026',
      penulis: admin,
      subforumId: 'video',
      urlVideo: 'https://kaskus.co.id/video/rakit-pc-hemat',
      durasiDetik: 754,
      waktuBuat: DateTime(2026, 12, 20, 19, 45),
    );
    t4.tambahBalasan(Balasan(
      id: 'b8',
      penulis: febiano,
      isi: 'Cendol meluncur Gan! Penjelasan airflow casing-nya daging banget buat yang baru pertama kali rakit.',
      waktu: DateTime(2026, 12, 20, 20, 15),
      jumlahCendol: 4,
    ));
    video.tambahThread(t4);

    return DataForum(
      pengguna: [febiano, siti, mod, admin],
      subforum: [obrolan, sfth, fjb, otomotif, video],
    );
  }
}
