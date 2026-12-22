import 'package:flutter/material.dart';
import '../models/tugas.dart';
import 'kartu_tugas.dart';

class KisiKartu extends StatelessWidget {
  final List<Tugas> daftarTugas;
  final Function(int) onUbah;
  final Function(Tugas) onBuka;

  const KisiKartu({
    super.key,
    required this.daftarTugas,
    required this.onUbah,
    required this.onBuka,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final jumlahKolom = constraints.maxWidth >= 600 ? 2 : 1;
        final lebarKartu =
            (constraints.maxWidth - (jumlahKolom - 1) * 12) /
                jumlahKolom;

        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: List.generate(
            daftarTugas.length,
            (index) {
              final tugas = daftarTugas[index];

              return SizedBox(
                width: lebarKartu,
                child: KartuTugas(
                  tugas: tugas,
                  onUbah: () => onUbah(index),
                  onBuka: () => onBuka(tugas),
                ),
              );
            },
          ),
        );
      },
    );
  }
}