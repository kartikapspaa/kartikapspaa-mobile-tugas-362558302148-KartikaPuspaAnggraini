import 'package:flutter/material.dart';
import '../models/tugas.dart';
import '../widgets/kisi_kartu.dart';

class DaftarTugasLayar extends StatefulWidget {
  const DaftarTugasLayar({super.key});

  @override
  State<DaftarTugasLayar> createState() =>
      _DaftarTugasLayarState();
}

class _DaftarTugasLayarState extends State<DaftarTugasLayar> {
  final List<Tugas> daftarTugas = [
    Tugas(judul: 'Baca materi Dart', selesai: true),
    Tugas(judul: 'Rancang layar daftar'),
    Tugas(
      judul: 'Susun laporan praktikum pemrograman perangkat bergerak',
    ),
  ];

  void ubahStatus(int index) {
    setState(() {
      daftarTugas[index].selesai =
          !daftarTugas[index].selesai;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tugas Kuliah'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: KisiKartu(
            daftarTugas: daftarTugas,
            onUbah: ubahStatus,
          ),
        ),
      ),
    );
  }
}
