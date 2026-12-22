import 'package:geolocator/geolocator.dart';

abstract interface class ServiceLokasi {
  Future<bool> layananAktif();

  Future<LocationPermission> cekIzin();

  Future<LocationPermission> mintaIzin();

  Future<({double lintang, double bujur})> posisi();

  Future<void> bukaPengaturanAplikasi();

  Future<void> bukaPengaturanLokasi();
}

class ServiceGeolocator implements ServiceLokasi {
  const ServiceGeolocator();

  @override
  Future<bool> layananAktif() {
    return Geolocator.isLocationServiceEnabled();
  }

  @override
  Future<LocationPermission> cekIzin() {
    return Geolocator.checkPermission();
  }

  @override
  Future<LocationPermission> mintaIzin() {
    return Geolocator.requestPermission();
  }

  @override
  Future<({double lintang, double bujur})> posisi() async {
    final posisi = await Geolocator.getCurrentPosition();

    return (
      lintang: posisi.latitude,
      bujur: posisi.longitude,
    );
  }

  @override
  Future<void> bukaPengaturanAplikasi() async {
    await Geolocator.openAppSettings();
  }

  @override
  Future<void> bukaPengaturanLokasi() async {
    await Geolocator.openLocationSettings();
  }
}