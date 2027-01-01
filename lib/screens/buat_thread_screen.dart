// ============================================================
// FILE: lib/screens/buat_thread_screen.dart
// ============================================================

import 'package:flutter/material.dart';

import '../models/subforum.dart';
import '../models/thread.dart';
import '../services/forum_service.dart';
import '../tema.dart';

enum _Jenis { diskusi, jualBeli, video }

/// Formulir untuk membuat thread baru (diskusi, jual beli, atau video).
/// Jika [subforum] tidak diberikan (misalnya dibuka dari tombol "+ Buat Thread"
/// di Sidebar), pengguna dapat memilih komunitas tujuan langsung di formulir.
class BuatThreadScreen extends StatefulWidget {
  final ForumService service;
  final Subforum? subforum;

  const BuatThreadScreen({
    super.key,
    required this.service,
    this.subforum,
  });

  @override
  State<BuatThreadScreen> createState() => _BuatThreadScreenState();
}

class _BuatThreadScreenState extends State<BuatThreadScreen> {
  final _kunci = GlobalKey<FormState>();
  final _judulC = TextEditingController();
  final _isiC = TextEditingController();
  final _topikC = TextEditingController();
  final _hargaC = TextEditingController();
  final _lokasiC = TextEditingController();
  final _urlC = TextEditingController();
  final _durasiC = TextEditingController();

  late Subforum _subforumTerpilih;
  _Jenis _jenis = _Jenis.diskusi;
  KondisiBarang _kondisi = KondisiBarang.baru;

  @override
  void initState() {
    super.initState();
    _subforumTerpilih = widget.subforum ?? widget.service.daftarSubforum.first;
  }

  @override
  void dispose() {
    _judulC.dispose();
    _isiC.dispose();
    _topikC.dispose();
    _hargaC.dispose();
    _lokasiC.dispose();
    _urlC.dispose();
    _durasiC.dispose();
    super.dispose();
  }

  String? _wajib(String nama, String? nilai) {
    if (nilai == null || nilai.trim().isEmpty) return '$nama wajib diisi';
    return null;
  }

  String? _angka(String nama, String? nilai) {
    final angka = int.tryParse((nilai ?? '').trim());
    if (angka == null || angka < 0) return '$nama harus berupa angka';
    return null;
  }

  void _simpan() {
    if (!(_kunci.currentState?.validate() ?? false)) return;

    final service = widget.service;
    final id = service.idBaru('t');
    final judul = _judulC.text.trim();
    final penulis = service.penggunaAktif;
    final subforumId = _subforumTerpilih.id;

    final Thread thread = switch (_jenis) {
      _Jenis.diskusi => ThreadDiskusi(
          id: id,
          judul: judul,
          penulis: penulis,
          subforumId: subforumId,
          topik: _topikC.text.trim(),
        ),
      _Jenis.jualBeli => ThreadJualBeli(
          id: id,
          judul: judul,
          penulis: penulis,
          subforumId: subforumId,
          harga: int.parse(_hargaC.text.trim()),
          lokasi: _lokasiC.text.trim(),
          kondisi: _kondisi,
        ),
      _Jenis.video => ThreadVideo(
          id: id,
          judul: judul,
          penulis: penulis,
          subforumId: subforumId,
          urlVideo: _urlC.text.trim(),
          durasiDetik: int.parse(_durasiC.text.trim()),
        ),
    };

    service.tambahThread(_subforumTerpilih, thread, isiAwal: _isiC.text);
    Navigator.of(context).pop(true);
  }

  Widget _kolom(
    TextEditingController pengendali,
    String label, {
    String? Function(String?)? validator,
    TextInputType? tipe,
    int maxBaris = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: pengendali,
        keyboardType: tipe,
        maxLines: maxBaris,
        validator: validator,
        decoration: InputDecoration(labelText: label),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
    final judulAppBar = widget.subforum != null
        ? 'Buat thread di ${widget.subforum!.nama}'
        : 'Buat Thread Baru';

    return Scaffold(
      appBar: AppBar(title: Text(judulAppBar)),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Form(
            key: _kunci,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (widget.subforum == null) ...[
                  Text(
                    'Pilih komunitas / subforum',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: c.teksUtama,
                    ),
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<Subforum>(
                    initialValue: _subforumTerpilih,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.groups_outlined),
                    ),
                    items: [
                      for (final s in widget.service.daftarSubforum)
                        DropdownMenuItem<Subforum>(
                          value: s,
                          child: Text(s.nama),
                        ),
                    ],
                    onChanged: (nilai) {
                      if (nilai != null) {
                        setState(() => _subforumTerpilih = nilai);
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                ],
                Text(
                  'Jenis thread',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: c.teksUtama,
                  ),
                ),
                const SizedBox(height: 8),
                SegmentedButton<_Jenis>(
                  segments: const [
                    ButtonSegment(value: _Jenis.diskusi, label: Text('Diskusi')),
                    ButtonSegment(
                      value: _Jenis.jualBeli,
                      label: Text('Jual Beli'),
                    ),
                    ButtonSegment(value: _Jenis.video, label: Text('Video')),
                  ],
                  selected: {_jenis},
                  onSelectionChanged: (pilihan) =>
                      setState(() => _jenis = pilihan.first),
                ),
                const SizedBox(height: 16),
                _kolom(_judulC, 'Judul', validator: (v) => _wajib('Judul', v)),
                if (_jenis == _Jenis.diskusi)
                  _kolom(
                    _topikC,
                    'Topik',
                    validator: (v) => _wajib('Topik', v),
                  ),
                if (_jenis == _Jenis.jualBeli) ...[
                  _kolom(
                    _hargaC,
                    'Harga (Rp)',
                    tipe: TextInputType.number,
                    validator: (v) => _angka('Harga', v),
                  ),
                  _kolom(
                    _lokasiC,
                    'Lokasi',
                    validator: (v) => _wajib('Lokasi', v),
                  ),
                  Text(
                    'Kondisi barang',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: c.teksUtama,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SegmentedButton<KondisiBarang>(
                    segments: [
                      for (final k in KondisiBarang.values)
                        ButtonSegment<KondisiBarang>(
                          value: k,
                          label: Text(k.label),
                        ),
                    ],
                    selected: {_kondisi},
                    onSelectionChanged: (pilihan) =>
                        setState(() => _kondisi = pilihan.first),
                  ),
                  const SizedBox(height: 16),
                ],
                if (_jenis == _Jenis.video) ...[
                  _kolom(
                    _urlC,
                    'URL video',
                    validator: (v) => _wajib('URL video', v),
                  ),
                  _kolom(
                    _durasiC,
                    'Durasi (detik)',
                    tipe: TextInputType.number,
                    validator: (v) => _angka('Durasi', v),
                  ),
                ],
                _kolom(_isiC, 'Isi pertama (opsional)', maxBaris: 4),
                const SizedBox(height: 8),
                SizedBox(
                  height: 48,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: warnaOranyeKaskus,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: _simpan,
                    icon: const Icon(Icons.send_outlined),
                    label: const Text('Terbitkan thread'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
