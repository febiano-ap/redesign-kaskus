import 'package:flutter/material.dart';

import '../services/forum_service.dart';
import '../tema.dart';
import 'daftar_subforum_screen.dart';

/// Login demo (tanpa server). Semua akun contoh memakai kata sandi yang sama.
class LoginScreen extends StatefulWidget {
  final ForumService service;

  const LoginScreen({super.key, required this.service});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  static const _sandiDemo = '123456';
  final _namaC = TextEditingController();
  final _sandiC = TextEditingController();
  String? _galat;
  bool _sembunyi = true;

  @override
  void dispose() {
    _namaC.dispose();
    _sandiC.dispose();
    super.dispose();
  }

  void _masuk() {
    final nama = _namaC.text.trim().toLowerCase();
    final cocok = widget.service.daftarPengguna.where(
      (p) => p.username.toLowerCase() == nama || p.email.toLowerCase() == nama,
    );

    if (cocok.isEmpty || _sandiC.text != _sandiDemo) {
      setState(() => _galat = 'Username atau kata sandi salah.');
      return;
    }

    widget.service.gantiPengguna(cocok.first);
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => DaftarSubforumScreen(service: widget.service),
      ),
    );
  }

  InputDecoration _hias(String label, IconData ikon) => InputDecoration(
        labelText: label,
        prefixIcon: Icon(ikon),
        filled: true,
        fillColor: warnaLatar,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      );

  Widget _header() => Container(
        width: double.infinity,
        height: 300,
        decoration: const BoxDecoration(
          color: warnaTinta,
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(36)),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 38,
              backgroundColor: warnaAksen,
              child: Icon(Icons.forum, size: 40, color: warnaTinta),
            ),
            SizedBox(height: 14),
            Text(
              'Kaskus Redesign',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'Ngobrol, jual beli, dan berbagi',
              style: TextStyle(color: Colors.white70),
            ),
            SizedBox(height: 30),
          ],
        ),
      );

  Widget _form() => Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1F000000),
              blurRadius: 24,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _namaC,
              textInputAction: TextInputAction.next,
              decoration: _hias('Username atau email', Icons.person_outline),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _sandiC,
              obscureText: _sembunyi,
              onSubmitted: (_) => _masuk(),
              decoration: _hias('Kata sandi', Icons.lock_outline).copyWith(
                errorText: _galat,
                suffixIcon: IconButton(
                  icon: Icon(
                    _sembunyi ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () => setState(() => _sembunyi = !_sembunyi),
                ),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: warnaAksen,
                foregroundColor: warnaTinta,
                minimumSize: const Size.fromHeight(52),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onPressed: _masuk,
              child: const Text('Masuk'),
            ),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            _header(),
            // Kartu form sedikit menimpa header.
            Transform.translate(
              offset: const Offset(0, -36),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: _form(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
