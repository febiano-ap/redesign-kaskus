// ============================================================
// FILE: lib/widgets/avatar_pengguna.dart
// ============================================================

import 'package:flutter/material.dart';

import '../models/pengguna.dart';
import '../tema.dart';

/// Lingkaran avatar flat minimalis berisi huruf pertama username.
class AvatarPengguna extends StatelessWidget {
  final Pengguna pengguna;
  final double radius;

  const AvatarPengguna({super.key, required this.pengguna, this.radius = 20});

  @override
  Widget build(BuildContext context) {
    final c = context.kaskus;
    final nama = pengguna.username;
    final huruf = nama.isEmpty ? '?' : nama[0].toUpperCase();
    return Container(
      width: radius * 2,
      height: radius * 2,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: c.permukaanSekunder,
        shape: BoxShape.circle,
        border: Border.all(color: c.garis, width: 1),
      ),
      child: Text(
        huruf,
        style: TextStyle(
          color: c.teksUtama,
          fontSize: radius * 0.85,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
