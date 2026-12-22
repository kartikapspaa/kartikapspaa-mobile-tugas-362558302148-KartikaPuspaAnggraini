import 'package:flutter/material.dart';
import '../models/tugas.dart';

class KartuTugas extends StatelessWidget {
  final Tugas tugas;
  final VoidCallback onUbah;

  const KartuTugas({
    super.key,
    required this.tugas,
    required this.onUbah,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Text(
                tugas.judul,
              ),
            ),
            Checkbox(
              value: tugas.selesai,
              semanticLabel: 'Status ${tugas.judul}',
              onChanged: (value) {
                onUbah();
              },
            ),
          ],
        ),
      ),
    );
  }
}
