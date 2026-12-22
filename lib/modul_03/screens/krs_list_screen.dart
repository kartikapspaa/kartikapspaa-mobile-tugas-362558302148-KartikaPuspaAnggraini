import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/krs_course.dart';
import '../widgets/krs_course_tile.dart';
import 'add_krs_screen.dart';

const int batasSksSemester = 24;
const int ambangPeringatanSks = 21;

class KrsListScreen extends StatefulWidget {
  const KrsListScreen({super.key});

  @override
  State<KrsListScreen> createState() => _KrsListScreenState();
}

class _KrsListScreenState extends State<KrsListScreen> {
  /// Perhatikan `List<KrsCourse>.of(...)`.
  /// `getInitialCourses()` mengembalikan list `const`, dan list `const`
  /// TIDAK DAPAT DIUBAH. Tanpa penyalinan ini, add() dan removeWhere()
  /// akan melempar UnsupportedError saat dijalankan.
  final List<KrsCourse> _courses =
      List<KrsCourse>.of(KrsCourse.getInitialCourses());

  int get _totalSks =>
      _courses.fold(0, (jumlah, course) => jumlah + course.sks);


// Tidak ada nilai yang dikembalikan.
void _bukaDetail(KrsCourse course) {
  context.push('/modul-03/detail/${course.code}');
}

@override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rencana Studi (KRS)'),
        backgroundColor: const Color(0xFF0284C7),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.blue.shade50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total SKS Diambil:',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  '$_totalSks / $batasSksSemester SKS',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: _totalSks > ambangPeringatanSks
                        ? Colors.red
                        : Colors.green.shade700,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _courses.isEmpty
                ? const Center(child: Text('Belum ada mata kuliah yang diambil.'))
                : ListView.builder(
                    itemCount: _courses.length,
                    itemBuilder: (context, index) {
                      final course = _courses[index];
                      return KrsCourseTile(
                        course: course,
                        onTap: () => _bukaDetail(course),
                        onDelete: () => _konfirmasiHapus(course),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _bukaFormTambah,
        backgroundColor: const Color(0xFF0284C7),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Tambah MK'),
      ),
    );
  }

void _tampilkanPesan(String pesan) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(pesan),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

// Menerima hasil lewat Navigator.pop.
Future<void> _bukaFormTambah() async {
  final KrsCourse? courseBaru = await Navigator.push<KrsCourse>(
    context,
    MaterialPageRoute<KrsCourse>(builder: (_) => const AddKrsScreen()),
  );

  // Tombol kembali ditekan tanpa menyimpan.
  if (!mounted || courseBaru == null) return;

  final bool duplikat = _courses.any(
    (course) => course.code.toUpperCase() == courseBaru.code.toUpperCase(),
  );
  if (duplikat) {
    _tampilkanPesan('Kode ${courseBaru.code} sudah ada di rencana studi.');
    return;
  }

  final int totalBaru = _totalSks + courseBaru.sks;
  if (totalBaru > batasSksSemester) {
    _tampilkanPesan(
      'Total SKS akan menjadi $totalBaru, melebihi batas '
      '$batasSksSemester SKS.',
    );
    return;
  }

  setState(() => _courses.add(courseBaru));
  _tampilkanPesan('${courseBaru.name} ditambahkan ke rencana studi.');
}

Future<void> _konfirmasiHapus(KrsCourse course) async {
  // Ambil warna SEBELUM await, agar tidak memakai context
  // setelah jeda asynchronous.
  final Color errorColor = Theme.of(context).colorScheme.error;

  final bool? dikonfirmasi = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Hapus mata kuliah?'),
      content: Text(
        'Yakin ingin membatalkan pengambilan "${course.name}" '
        '(${course.sks} SKS)?',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: const Text('Batal'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: errorColor),
          onPressed: () => Navigator.pop(dialogContext, true),
          child: const Text('Hapus'),
        ),
      ],
    ),
  );

  if (!mounted || dikonfirmasi != true) return;

  setState(() => _courses.removeWhere((item) => item.code == course.code));
  _tampilkanPesan('${course.name} dihapus dari rencana studi.');
}
}