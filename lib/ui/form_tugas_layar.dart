import 'package:flutter/material.dart';

import '../modul_04/data/hasil_pilih.dart';
import '../modul_04/widgets/bagian_lampiran.dart';
import '../modul_04/models/tugas.dart';

class FormTugasLayar extends StatefulWidget {
  final PerangkatLampiran? perangkat;

  const FormTugasLayar({
    super.key,
    this.perangkat,
  });

  @override
  State<FormTugasLayar> createState() => _FormTugasLayarState();
}

class _FormTugasLayarState extends State<FormTugasLayar> {
  final _formKey = GlobalKey<FormState>();
  final _judulController = TextEditingController();

  bool _memilih = false;
  String? _lampiran;
  HasilPilih? _hasil;

  @override
  void dispose() {
    _judulController.dispose();
    super.dispose();
  }

  void simpan() {
    if (_formKey.currentState!.validate()) {
      final tugas = Tugas(
        judul: _judulController.text.trim(),
        lampiran: _lampiran,
      );

      Navigator.pop(context, tugas);
    }
  }

  Future<void> _pilih(SumberLampiran sumber) async {
    setState(() {
      _memilih = true;
      _hasil = null;
    });

    HasilPilih hasil;

    try {
      hasil = await widget.perangkat!.pilih(sumber);
    } catch (_) {
      hasil = const Galat('Lampiran tidak dapat dipilih. Coba lagi.');
    }

    if (!mounted) return;

    setState(() {
      if (hasil is Berhasil) {
        _lampiran = hasil.lampiran;
      }

      _hasil = hasil;
      _memilih = false;
    });
  }

  void _bukaPengaturan() {
    widget.perangkat!.bukaPengaturan(_hasil!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Tugas'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _judulController,
                decoration: const InputDecoration(
                  labelText: 'Judul tugas',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().length < 4) {
                    return 'Judul minimal 4 karakter.';
                  }
                  return null;
                },
              ),
              if (widget.perangkat != null)
                BagianLampiran(
                  memilih: _memilih,
                  lampiran: _lampiran,
                  hasil: _hasil,
                  onPilih: _pilih,
                  onPengaturan: _bukaPengaturan,
                ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _memilih ? null : simpan,
                child: const Text('Simpan'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Batal'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}