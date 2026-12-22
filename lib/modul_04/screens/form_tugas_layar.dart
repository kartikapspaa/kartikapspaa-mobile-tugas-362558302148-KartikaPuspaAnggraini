import 'package:flutter/material.dart';
import '../models/tugas.dart';

class FormTugasLayar extends StatefulWidget {
  const FormTugasLayar({super.key});

  @override
  State<FormTugasLayar> createState() => _FormTugasLayarState();
}

class _FormTugasLayarState extends State<FormTugasLayar> {
  final _formKey = GlobalKey<FormState>();
  final _judulController = TextEditingController();

  @override
  void dispose() {
    _judulController.dispose();
    super.dispose();
  }

  void simpan() {
    if (_formKey.currentState!.validate()) {
      final tugas = Tugas(
        judul: _judulController.text.trim(),
      );

      Navigator.pop(context, tugas);
    }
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
          child: Column(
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
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: simpan,
                  child: const Text('Simpan'),
                ),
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