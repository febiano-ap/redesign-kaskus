// ============================================================
// FILE: lib/widgets/lencana_peran.dart
// ============================================================

import 'package:flutter/material.dart';

import '../models/pengguna.dart';

/// Label kecil berwarna yang menampilkan peran pengguna.
/// Teksnya berasal dari labelPeran() (polymorphism), jadi widget ini
/// tidak perlu tahu jenis penggunanya.
class LencanaPeran extends StatelessWidget {
  final Pengguna pengguna;

  const LencanaPeran({super.key, required this.pengguna});

  Color _warna() {
    if (pengguna is Admin) return Colors.red.shade700;
    if (pengguna is Moderator) return Colors.green.shade700;
    if (pengguna is MemberPlus) return Colors.amber.shade800;
    return Colors.blueGrey;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: _warna(),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        pengguna.labelPeran(),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
