// ============================================================
// FILE: lib/widgets/kartu_thread.dart
// ============================================================

import 'package:flutter/material.dart';

import '../models/thread.dart';
import '../tema.dart';

/// Satu baris thread di daftar thread.
class KartuThread extends StatelessWidget {
  final Thread thread;
  final VoidCallback? onTap;

  const KartuThread({super.key, required this.thread, this.onTap});

  IconData _ikon() {
    if (thread is ThreadJualBeli) return Icons.sell_outlined;
    if (thread is ThreadVideo) return Icons.play_circle_outline;
    return Icons.forum_outlined;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: warnaGaris),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(_ikon(), color: warnaTinta),
        title: Text(
          thread.judul,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        // Ringkasan dibuat oleh tiap jenis thread (polymorphism).
        subtitle: Text(thread.tampilkanRingkasan()),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.chat_bubble_outline, size: 16),
            const SizedBox(width: 4),
            Text('${thread.jumlahBalasan}'),
          ],
        ),
      ),
    );
  }
}
