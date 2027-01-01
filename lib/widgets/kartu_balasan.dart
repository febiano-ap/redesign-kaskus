// ============================================================
// FILE: lib/widgets/kartu_balasan.dart
// ============================================================

import 'package:flutter/material.dart';

import '../models/balasan.dart';
import '../services/format.dart';
import '../tema.dart';
import 'avatar_pengguna.dart';
import 'lencana_peran.dart';

/// Satu balasan di dalam thread (mendukung Light & Dark Mode).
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
    final c = context.kaskus;
    final kutipan = balasan.balasanDikutip;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: dekorasiKartu(context),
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
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          balasan.penulis.username,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: c.teksUtama,
                          ),
                        ),
                        LencanaPeran(pengguna: balasan.penulis),
                      ],
                    ),
                    Text(
                      formatWaktu(balasan.waktu),
                      style: TextStyle(fontSize: 12, color: c.teksSekunder),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (kutipan != null)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: c.permukaanSekunder,
                borderRadius: BorderRadius.circular(radiusKecil),
                border: Border(
                  left: BorderSide(color: c.garis, width: 2),
                ),
              ),
              child: Text(
                kutipan.ringkasan(80),
                style: TextStyle(fontSize: 12, color: c.teksSekunder),
              ),
            ),
          Text(
            balasan.isi,
            style: TextStyle(color: c.teksUtama, height: 1.45),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              TextButton.icon(
                style: TextButton.styleFrom(foregroundColor: c.cendol),
                onPressed: onCendol,
                icon: const Icon(Icons.favorite_border, size: 18),
                label: Text('Cendol ${balasan.jumlahCendol}'),
              ),
              if (onKutip != null)
                TextButton.icon(
                  style: TextButton.styleFrom(foregroundColor: c.teksSekunder),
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
