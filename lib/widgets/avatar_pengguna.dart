// ============================================================
// FILE: lib/widgets/avatar_pengguna.dart
// ============================================================

import 'package:flutter/material.dart';

import '../models/pengguna.dart';
import '../tema.dart';

/// Lingkaran berisi huruf pertama username.
class AvatarPengguna extends StatelessWidget {
  final Pengguna pengguna;
  final double radius;

  const AvatarPengguna({super.key, required this.pengguna, this.radius = 20});

  @override
  Widget build(BuildContext context) {
    final nama = pengguna.username;
    final huruf = nama.isEmpty ? '?' : nama[0].toUpperCase();
    return CircleAvatar(
      radius: radius,
      backgroundColor: warnaBiruKaskus,
      child: Text(
        huruf,
        style: TextStyle(
          color: Colors.white,
          fontSize: radius * 0.9,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
