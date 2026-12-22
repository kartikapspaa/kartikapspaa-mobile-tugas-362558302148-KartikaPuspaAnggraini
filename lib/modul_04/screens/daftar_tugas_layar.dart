
import 'package:flutter/material.dart';

import '../models/tugas.dart';
import '../widgets/kartu_tugas.dart';
import '../data/hasil_pilih.dart';
import 'form_tugas_layar.dart';
import 'detail_tugas_layar.dart';

class DaftarTugasLayar extends StatefulWidget {
  final PerangkatLampiran? perangkat;

  const DaftarTugasLayar({
    super.key,
    this.perangkat,
  });

  @override
  State<DaftarTugasLayar> createState() => _DaftarTugasLayarState();
}

class _DaftarTugasLayarState extends State<DaftarTugasLayar> {
  final List<Tugas> daftar = [
    Tugas(judul: 'Baca materi Dart'),
    Tugas(judul: 'Rancang layar daftar'),
  ];

  Future<void> tambahTugas() async {
    final hasil = await Navigator.push<Tugas>(
      context,
      MaterialPageRoute(
        builder: (context) => FormTugasLayar(
          perangkat: widget.perangkat,
        ),
      ),
    );

    if (!mounted || hasil == null) return;

    setState(() {
      daftar.add(hasil);
    });
  }

  void bukaDetail(Tugas tugas) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailTugasLayar(tugas: tugas),
      ),
    ).then((_) {
      if (mounted) setState(() {});
    });
  }

  void ubahStatus(int index) {
    setState(() {
      daftar[index].selesai = !daftar[index].selesai;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tugas Kuliah'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: daftar.length,
          itemBuilder: (context, index) {
            final tugas = daftar[index];

            return KartuTugas(
              tugas: tugas,
              onUbah: () => ubahStatus(index),
              onBuka: () => bukaDetail(tugas),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: tambahTugas,
        tooltip: 'Tambah tugas',
        child: const Icon(Icons.add),
      ),
    );
  }
}
