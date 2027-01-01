# PRD: Redesign UI/UX Kaskus (Flutter Web & Mobile)

## Tujuan
Memodernisasi tampilan aplikasi Kaskus agar bersih, nyaman dibaca, responsif (Web & Mobile), dan menarik user kembali menggunakan aplikasi tanpa menghilangkan identitas khas Kaskus.

## Panduan Visual (Design System)
- **Warna Primer:** Biru Kaskus (`#1998ED`) untuk aksen utama & menu aktif.
- **Warna Sekunder:** Oranye Kaskus (`#FF6B00`) untuk badge Hot Thread & tombol CTA.
- **Warna Reputasi:** Hijau (`#22C55E`) untuk Cendol, Merah (`#EF4444`) untuk Bata.
- **Background:** Abu-abu terang (`#F5F7FA`) untuk Light Mode, dan dukung toggle Dark Mode (`#0F1419`) secara menyeluruh.
- **Gaya UI:** Card-based feed dengan sudut membulat (`12px`), bayangan tipis, jarak antar elemen (*whitespace*) lega, thumbnail membulat, dan maksimal 2–3 baris preview teks agar mudah dipindai.

## Struktur Navigasi & Sidebar (Responsif)
- **Desktop/Web:** Left Sidebar tetap (fixed) di sisi kiri + konten utama di tengah.
- **Mobile:** Drawer atau Bottom Navigation Bar.
- **CTA Utama di Sidebar:** Tombol menonjol **"+ Buat Thread"** di bagian atas/bawah sidebar.
- **7 Menu Inti Sidebar:**
  1. **Beranda (Home):** Feed thread terbaru & rekomendasi, dilengkapi filter cepat (*Hot Thread*, *Terbaru*, *Diikuti*) dan **Search Bar** real-time berdasarkan judul/kategori.
  2. **Hot Thread (HT):** Daftar thread paling viral/tinggi Cendol dengan badge khusus HT.
  3. **Komunitas / Forum:** Daftar 4–5 sub-forum populer (*Teknologi*, *Otomotif*, *Horor/SFTH*, *Bola*) dalam tampilan rapi + tombol "Lihat Semua".
  4. **FJB (Jual Beli):** Layout grid 2 kolom modern ala marketplace (gambar produk, harga, lokasi, kondisi barang).
  5. **Tersimpan (Bookmark):** Daftar thread yang disimpan user, lengkap dengan tampilan *empty state* jika masih kosong.
  6. **Notifikasi / Pesan:** Daftar notifikasi balasan/quote komentar, kiriman Cendol, dan pesan dengan indikator belum dibaca (*unread*).
  7. **Profil & Pengaturan:** Foto profil, nama user, **badge pangkat Kaskuser** (*Newbie*, *Kaskuser*, *Aktivis Kaskus*) + *progress bar* ke pangkat berikutnya, total Cendol & Bata, riwayat thread, dan **toggle Dark Mode**.

## Fungsi Interaktif Utama
- **Reputasi Cendol & Bata:** Tombol interaktif dengan animasi ringan yang langsung mengupdate jumlah reputasi secara real-time.
- **Detail Thread & Komentar Berjenjang:** Tampilan komentar *nested* dengan garis vertikal tipis di sisi kiri (gaya Reddit/Threads) yang bisa dilipat (*collapse*) agar diskusi panjang tetap rapi.
- **Form Buat Thread:** Input judul, pilih kategori/komunitas, isi konten, dan opsi link gambar; langsung masuk ke feed Beranda saat disubmit.
- **Bookmark & Filter:** User bisa menyimpan thread dari feed dan memfilter thread lewat Search Bar atau kategori komunitas.

## Aturan Teknis (PBO)
- Pertahankan arsitektur PBO yang sudah ada di folder `lib/models` dan `lib/services`.
- Pisahkan komponen UI baru secara modular di dalam folder `lib/widgets`.
- Pastikan tidak ada error *overflow* UI di ukuran layar Web maupun Mobile.
