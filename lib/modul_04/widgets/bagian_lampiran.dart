
import 'package:flutter/material.dart';

import '../data/hasil_pilih.dart';

class BagianLampiran extends StatelessWidget {
  final bool memilih;
  final String? lampiran;
  final HasilPilih? hasil;
  final Function(SumberLampiran) onPilih;
  final VoidCallback onPengaturan;

  const BagianLampiran({
    super.key,
    required this.memilih,
    required this.lampiran,
    required this.hasil,
    required this.onPilih,
    required this.onPengaturan,
  });

  String? pesan(HasilPilih? hasil) {
    return switch (hasil) {
      Berhasil() => 'Lampiran berhasil dipilih.',
      Dibatalkan() => 'Pemilihan dibatalkan.',
      Ditolak() => 'Izin ditolak. Silakan coba lagi.',
      DitolakPermanen() => 'Izin ditolak permanen.',
      LayananMati() => 'Layanan lokasi sedang mati.',
      Galat(:final pesan) => pesan,
      null => null,
    };
  }

  @override
  Widget build(BuildContext context) {
    final perluPengaturan =
        hasil is DitolakPermanen || hasil is LayananMati;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        const Text(
          'Lampiran',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (final sumber in SumberLampiran.values)
              OutlinedButton(
                onPressed: memilih ? null : () => onPilih(sumber),
                child: Text('Pilih ${sumber.name}'),
              ),
          ],
        ),
        if (memilih) const LinearProgressIndicator(),
        if (lampiran != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text('Lampiran: $lampiran'),
          ),
        if (pesan(hasil) != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(pesan(hasil)!),
          ),
        if (perluPengaturan)
          TextButton(
            onPressed: onPengaturan,
            child: const Text('Buka pengaturan'),
          ),
      ],
    );
  }
}
