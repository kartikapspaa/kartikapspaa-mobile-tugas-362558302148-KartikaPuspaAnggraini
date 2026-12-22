import 'hasil_pilih.dart';
import 'pemilih_berkas.dart';
import 'pemilih_foto.dart';
import 'pemilih_lokasi.dart';
import 'service_lokasi.dart';

class PerangkatNyata implements PerangkatLampiran {
  final ServiceLokasi _lokasi;

  const PerangkatNyata([
    this._lokasi = const ServiceGeolocator(),
  ]);

  @override
  Future<HasilPilih> pilih(SumberLampiran sumber) {
    return switch (sumber) {
      SumberLampiran.foto => pilihFoto(),
      SumberLampiran.berkas => pilihBerkas(),
      SumberLampiran.lokasi => pilihLokasi(_lokasi),
    };
  }

  @override
  Future<void> bukaPengaturan(HasilPilih hasil) {
    return switch (hasil) {
      LayananMati() => _lokasi.bukaPengaturanLokasi(),
      DitolakPermanen() => _lokasi.bukaPengaturanAplikasi(),
      Berhasil() ||
      Dibatalkan() ||
      Ditolak() ||
      Galat() => Future.value(),
    };
  }
}