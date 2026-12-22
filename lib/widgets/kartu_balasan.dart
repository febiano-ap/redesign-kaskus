// ============================================================
// FILE: lib/widgets/kartu_balasan.dart
// ============================================================

import 'package:flutter/material.dart';

import '../models/balasan.dart';
import '../services/format.dart';
import '../tema.dart';
import 'avatar_pengguna.dart';
import 'lencana_peran.dart';

/// Satu balasan di dalam thread.
class KartuBalasan extends StatelessWidget {
  final Balasan balasan;
  final VoidCallback? onCendol;
  final VoidCallback? onKutip;

  const KartuBalasan({
    super.key,
    required this.balasan,
    this.onCendol,
    this.onKutip,
  });

  @override
  Widget build(BuildContext context) {
    final kutipan = balasan.balasanDikutip;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: warnaGaris),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AvatarPengguna(pengguna: balasan.penulis, radius: 16),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          balasan.penulis.username,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        LencanaPeran(pengguna: balasan.penulis),
                      ],
                    ),
                    Text(
                      formatWaktu(balasan.waktu),
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (kutipan != null)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: warnaLatar,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                kutipan.ringkasan(80),
                style: const TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ),
          Text(balasan.isi),
          const SizedBox(height: 4),
          Row(
            children: [
              TextButton.icon(
                onPressed: onCendol,
                icon: const Icon(Icons.favorite_border, size: 18),
                label: Text('Cendol ${balasan.jumlahCendol}'),
              ),
              if (onKutip != null)
                TextButton.icon(
                  onPressed: onKutip,
                  icon: const Icon(Icons.format_quote, size: 18),
                  label: const Text('Kutip'),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
