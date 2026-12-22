
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'screens/announcement_list_screen.dart';
import 'screens/daftar_tugas_layar.dart';
import 'data/perangkat_nyata.dart';

class Modul04App extends StatelessWidget {
  const Modul04App({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Modul 04 — Poliwangi',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF0284C7),
          ),
          useMaterial3: true,
        ),
        home: const PilihanModul04Screen(),
      ),
    );
  }
}

class PilihanModul04Screen extends StatelessWidget {
  const PilihanModul04Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Modul 04'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => const AnnouncementListScreen(),
                  ),
                );
              },
              child: const Text('Networking & REST API'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => const DaftarTugasLayar(
                      perangkat: PerangkatNyata(),
                    ),
                  ),
                );
              },
              child: const Text('Layout Responsif'),
            ),
          ],
        ),
      ),
    );
  }
}
