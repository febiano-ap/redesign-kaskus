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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.forum, size: 64, color: warnaTinta),
              const SizedBox(height: 12),
              const Text(
                'Kaskus Redesign',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 32),
              TextField(
                controller: _namaC,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Username atau email',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _sandiC,
                obscureText: true,
                onSubmitted: (_) => _masuk(),
                decoration: InputDecoration(
                  labelText: 'Kata sandi',
                  border: const OutlineInputBorder(),
                  errorText: _galat,
                ),
              ),
              const SizedBox(height: 20),
              FilledButton(onPressed: _masuk, child: const Text('Masuk')),
            ],
          ),
        ),
      ),
    );
  }
}