import 'package:flutter/material.dart';
import '../models/krs_course.dart';

class CourseDetailScreen extends StatelessWidget {
  const CourseDetailScreen({super.key, required this.courseCode});

  final String courseCode; // Menerima parameter code dari GoRouter

  @override
  Widget build(BuildContext context) {
    // Cari data mata kuliah berdasarkan code yang dikirim
    final course = KrsCourse.getInitialCourses().firstWhere(
      (c) => c.code == courseCode,
      orElse: () => const KrsCourse(
        code: '-',
        name: 'Mata Kuliah Tidak Ditemukan',
        lecturer: '-',
        sks: 0,
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(course.name),
        backgroundColor: const Color(0xFF0284C7),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Kode: ${course.code}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Dosen: ${course.lecturer}', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text('SKS: ${course.sks}', style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}