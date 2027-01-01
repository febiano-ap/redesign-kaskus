// ============================================================
// FILE: lib/screens/login_screen.dart
// Halaman Masuk & Daftar Akun bergaya bersih & editorial
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/pengguna.dart';
import '../services/forum_service.dart';
import '../tema.dart';
import '../widgets/tombol_tema.dart';
import 'daftar_subforum_screen.dart';

enum _ModeAuth { masuk, daftar }

/// Halaman Masuk & Daftar akun baru.
class LoginScreen extends StatefulWidget {
  final ForumService service;

  const LoginScreen({super.key, required this.service});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _namaC = TextEditingController();
  final _emailC = TextEditingController();
  final _sandiC = TextEditingController();
  final _konfirmasiSandiC = TextEditingController();

  _ModeAuth _mode = _ModeAuth.masuk;
  String? _galat;
  bool _sembunyiSandi = true;
  bool _sembunyiKonfirmasi = true;

  @override
  void dispose() {
    _namaC.dispose();
    _emailC.dispose();
    _sandiC.dispose();
    _konfirmasiSandiC.dispose();
    super.dispose();
  }

  void _keBeranda() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => DaftarSubforumScreen(service: widget.service),
      ),
    );
  }

  void _gantiMode(_ModeAuth modeBaru) {
    if (_mode == modeBaru) return;
    setState(() {
      _mode = modeBaru;
      _galat = null;
    });
  }

  void _prosesMasuk() {
    final galat = widget.service.masuk(_namaC.text, _sandiC.text);
    if (galat != null) {
      setState(() => _galat = galat);
      return;
    }
    _keBeranda();
  }

  void _prosesDaftar() {
    if (_sandiC.text != _konfirmasiSandiC.text) {
      setState(() => _galat = 'Konfirmasi kata sandi tidak cocok.');
      return;
    }

    final galat = widget.service.daftarAkun(
      username: _namaC.text,
      email: _emailC.text,
      kataSandi: _sandiC.text,
    );
    if (galat != null) {
      setState(() => _galat = galat);
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Akun ${widget.service.penggunaAktif.username} berhasil dibuat.',
        ),
      ),
    );
    _keBeranda();
  }

  void _masukDemo(Pengguna p) {
    widget.service.gantiPengguna(p);
    _keBeranda();
  }

  Widget _tabGaris(BuildContext context, _ModeAuth target, String label) {
    final c = context.kaskus;
    final aktif = _mode == target;
    return Expanded(
      child: InkWell(
        onTap: () => _gantiMode(target),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: aktif ? c.primer : c.garis,
                width: aktif ? 2.2 : 1,
              ),
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              fontWeight: aktif ? FontWeight.w600 : FontWeight.w500,
              color: aktif ? c.primer : c.teksSekunder,
            ),
          ),
        ),
      ),
    );
  }

  Widget _kotakGalat(BuildContext context, String pesan) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: warnaBata.withAlpha(context.modeGelap ? 36 : 18),
        borderRadius: BorderRadius.circular(radiusKecil),
        border: Border.all(color: warnaBata.withAlpha(90)),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline_rounded, size: 17, color: warnaBata),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              pesan,
              style: const TextStyle(fontSize: 12.5, color: warnaBata),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bagianDemoCepat(BuildContext context) {
    final c = context.kaskus;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Divider(color: c.garis),
        const SizedBox(height: 12),
        Text(
          'Masuk cepat (akun demo)',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: c.teksSekunder,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final p in widget.service.daftarPengguna)
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  textStyle: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                onPressed: () => _masukDemo(p),
                child: Text('${p.username} · ${p.labelPeran()}'),
              ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
    final sedangDaftar = _mode == _ModeAuth.daftar;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                children: [
                  logoKataKaskus(
                    ukuran: 22,
                    lite: true,
                    warnaLite: c.teksUtama,
                  ),
                  const Spacer(),
                  const TombolModeTema(),
                ],
              ),
            ),
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 400),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          sedangDaftar
                              ? 'Buat akun KASKUS LITE'
                              : 'Masuk ke KASKUS LITE',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.3,
                            color: c.teksUtama,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          sedangDaftar
                              ? 'Gabung diskusi, jual beli, dan komunitas favoritmu.'
                              : 'Lanjutkan baca thread dan diskusi komunitasmu.',
                          style: TextStyle(
                            fontSize: 13.5,
                            color: c.teksSekunder,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Container(
                          decoration: dekorasiKartu(context),
                          padding: const EdgeInsets.fromLTRB(20, 6, 20, 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                children: [
                                  _tabGaris(context, _ModeAuth.masuk, 'Masuk'),
                                  _tabGaris(
                                    context,
                                    _ModeAuth.daftar,
                                    'Daftar',
                                  ),
                                ],
                              ),
                              const SizedBox(height: 18),
                              TextField(
                                controller: _namaC,
                                textInputAction: TextInputAction.next,
                                inputFormatters: sedangDaftar
                                    ? [
                                        LengthLimitingTextInputFormatter(
                                          ForumService.maksimalPanjangUsername,
                                        ),
                                      ]
                                    : null,
                                decoration: InputDecoration(
                                  labelText: sedangDaftar
                                      ? 'Username'
                                      : 'Username atau email',
                                  hintText: sedangDaftar
                                      ? 'contoh: budipratama'
                                      : 'febiano atau febiano@gmail.com',
                                ),
                              ),
                              if (sedangDaftar) ...[
                                const SizedBox(height: 12),
                                TextField(
                                  controller: _emailC,
                                  keyboardType: TextInputType.emailAddress,
                                  textInputAction: TextInputAction.next,
                                  decoration: const InputDecoration(
                                    labelText: 'Email',
                                    hintText: 'nama@gmail.com',
                                  ),
                                ),
                              ],
                              const SizedBox(height: 12),
                              TextField(
                                controller: _sandiC,
                                obscureText: _sembunyiSandi,
                                textInputAction: sedangDaftar
                                    ? TextInputAction.next
                                    : TextInputAction.done,
                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(
                                    ForumService.maksimalPanjangSandi,
                                  ),
                                ],
                                onSubmitted: (_) {
                                  if (!sedangDaftar) _prosesMasuk();
                                },
                                decoration: InputDecoration(
                                  labelText: 'Kata sandi',
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _sembunyiSandi
                                          ? Icons.visibility_off_outlined
                                          : Icons.visibility_outlined,
                                      size: 20,
                                    ),
                                    onPressed: () => setState(
                                      () => _sembunyiSandi = !_sembunyiSandi,
                                    ),
                                  ),
                                ),
                              ),
                              if (sedangDaftar) ...[
                                const SizedBox(height: 12),
                                TextField(
                                  controller: _konfirmasiSandiC,
                                  obscureText: _sembunyiKonfirmasi,
                                  textInputAction: TextInputAction.done,
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(
                                      ForumService.maksimalPanjangSandi,
                                    ),
                                  ],
                                  onSubmitted: (_) => _prosesDaftar(),
                                  decoration: InputDecoration(
                                    labelText: 'Konfirmasi kata sandi',
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _sembunyiKonfirmasi
                                            ? Icons.visibility_off_outlined
                                            : Icons.visibility_outlined,
                                        size: 20,
                                      ),
                                      onPressed: () => setState(
                                        () => _sembunyiKonfirmasi =
                                            !_sembunyiKonfirmasi,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                              if (_galat != null) _kotakGalat(context, _galat!),
                              const SizedBox(height: 18),
                              FilledButton(
                                style: FilledButton.styleFrom(
                                  backgroundColor: warnaOranyeKaskus,
                                  foregroundColor: Colors.white,
                                  minimumSize: const Size.fromHeight(46),
                                  textStyle: const TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                onPressed:
                                    sedangDaftar ? _prosesDaftar : _prosesMasuk,
                                child: Text(
                                  sedangDaftar ? 'Daftar & Masuk' : 'Masuk',
                                ),
                              ),
                              if (!sedangDaftar) _bagianDemoCepat(context),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
