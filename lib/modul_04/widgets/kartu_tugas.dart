import 'package:flutter/material.dart';
import '../models/tugas.dart';

class KartuTugas extends StatelessWidget {
  final Tugas tugas;
  final VoidCallback onUbah;
  final VoidCallback onBuka;

  const KartuTugas({
    super.key,
    required this.tugas,
    required this.onUbah,
    required this.onBuka,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(tugas.judul),
        subtitle: Text(
          tugas.selesai ? 'Selesai' : 'Belum selesai',
        ),
        leading: Checkbox(
          value: tugas.selesai,
          onChanged: (_) => onUbah(),
        ),
        onTap: onBuka,
      ),
    );
  }
}