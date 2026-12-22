import 'package:flutter/material.dart';
import '../models/tugas.dart';

class DetailTugasLayar extends StatefulWidget {
  final Tugas tugas;

  const DetailTugasLayar({
    super.key,
    required this.tugas,
  });

  @override
  State<DetailTugasLayar> createState() => _DetailTugasLayarState();
}

class _DetailTugasLayarState extends State<DetailTugasLayar> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Tugas'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: ListTile(
            leading: Checkbox(
              value: widget.tugas.selesai,
              onChanged: (value) {
                setState(() {
                  widget.tugas.selesai = value ?? false;
                });
              },
            ),
            title: Text(widget.tugas.judul),
            subtitle: Text(
              widget.tugas.selesai
                  ? 'Selesai'
                  : 'Belum selesai',
            ),
          ),
        ),
      ),
    );
  }
}