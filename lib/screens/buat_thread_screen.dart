// ============================================================
// FILE: lib/screens/buat_thread_screen.dart
// ============================================================

import 'package:flutter/material.dart';

import '../models/subforum.dart';
import '../models/thread.dart';
import '../services/forum_service.dart';

enum _Jenis { diskusi, jualBeli, video }

/// Formulir untuk membuat thread baru (diskusi, jual beli, atau video).
class BuatThreadScreen extends StatefulWidget {
  final ForumService service;
  final Subforum subforum;

  const BuatThreadScreen({
    super.key,
    required this.service,
    required this.subforum,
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

  _Jenis _jenis = _Jenis.diskusi;
  KondisiBarang _kondisi = KondisiBarang.baru;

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
    final subforumId = widget.subforum.id;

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

    service.tambahThread(widget.subforum, thread, isiAwal: _isiC.text);
    Navigator.of(context).pop();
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
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Buat thread di ${widget.subforum.nama}')),
      body: Form(
        key: _kunci,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Jenis thread',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            SegmentedButton<_Jenis>(
              segments: const [
                ButtonSegment(value: _Jenis.diskusi, label: Text('Diskusi')),
                ButtonSegment(value: _Jenis.jualBeli, label: Text('Jual Beli')),
                ButtonSegment(value: _Jenis.video, label: Text('Video')),
              ],
              selected: {_jenis},
              onSelectionChanged: (pilihan) =>
                  setState(() => _jenis = pilihan.first),
            ),
            const SizedBox(height: 16),
            _kolom(_judulC, 'Judul', validator: (v) => _wajib('Judul', v)),
            if (_jenis == _Jenis.diskusi)
              _kolom(_topikC, 'Topik', validator: (v) => _wajib('Topik', v)),
            if (_jenis == _Jenis.jualBeli) ...[
              _kolom(
                _hargaC,
                'Harga (Rp)',
                tipe: TextInputType.number,
                validator: (v) => _angka('Harga', v),
              ),
              _kolom(_lokasiC, 'Lokasi',
                  validator: (v) => _wajib('Lokasi', v)),
              const Text(
                'Kondisi barang',
                style: TextStyle(fontWeight: FontWeight.w600),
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
              _kolom(_urlC, 'URL video',
                  validator: (v) => _wajib('URL video', v)),
              _kolom(
                _durasiC,
                'Durasi (detik)',
                tipe: TextInputType.number,
                validator: (v) => _angka('Durasi', v),
              ),
            ],
            _kolom(_isiC, 'Isi pertama (opsional)', maxBaris: 4),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: _simpan,
              icon: const Icon(Icons.send_outlined),
              label: const Text('Terbitkan thread'),
            ),
          ],
        ),
      ),
    );
  }
}
