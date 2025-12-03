import '../../models/course_model.dart';
import '../entities/dashboard_feed.dart';

abstract class FeedRepository {
  Future<DashboardFeed> getDashboardFeed();
  Future<CourseDetail> getCourseDetail(String courseId);
}
