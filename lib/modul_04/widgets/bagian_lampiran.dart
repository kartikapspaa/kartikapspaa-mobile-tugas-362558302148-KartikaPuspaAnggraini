import 'package:flutter/material.dart';

class BagianLampiran extends StatelessWidget {
  final String? namaFile;

  const BagianLampiran({
    super.key,
    this.namaFile,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.attach_file),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            namaFile ?? 'Belum ada lampiran',
          ),
        ),
      ],
    );
  }
}