import '../models/announcement.dart';
import 'announcement_repository.dart';

class SampleAnnouncementRepository implements AnnouncementRepository {
  @override
  Future<List<Announcement>> getAnnouncements({String? category}) async {
    final data = Announcement.getSampleAnnouncements();

    if (category == null || category == 'Semua') {
      return data;
    }

    return data
        .where((item) =>
            item.category.toLowerCase() == category.toLowerCase())
        .toList();
  }

  @override
  Future<Announcement> addAnnouncement(Announcement announcement) async {
    return announcement;
  }
}