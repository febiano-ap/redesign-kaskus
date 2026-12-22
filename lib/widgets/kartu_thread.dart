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

  final String? namaSubforum;

  const KartuThread({
    this.namaSubforum,super.key, required this.thread, this.onTap});

  IconData _ikon() {
    if (thread is ThreadJualBeli) return Icons.sell_outlined;
    if (thread is ThreadVideo) return Icons.play_circle_outline;
    return Icons.forum_outlined;
  }

  @override
  Widget build(BuildContext context) {
    // Material dipakai (bukan Container berwarna) supaya ListTile punya
    // permukaan sendiri untuk warna latar dan efek sentuh.
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.white,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: warnaGaris),
        ),
        child: ListTile(
          onTap: onTap,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          leading: CircleAvatar(
            backgroundColor: warnaAksen.withAlpha(60),
            child: Icon(_ikon(), color: warnaTinta),
          ),
          title: Text(
            thread.judul,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          // Ringkasan dibuat oleh tiap jenis thread (polymorphism).
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (namaSubforum != null)
                Text(
                  namaSubforum!,
                  style: const TextStyle(fontSize: 11, color: warnaTinta),
                ),
              Text(
                thread.ringkasanSingkat(),
                style: const TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ],
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.chat_bubble_outline, size: 16),
              const SizedBox(width: 4),
              Text('${thread.jumlahBalasan}'),
            ],
          ),
        ),
      ),
    );
  }
}
