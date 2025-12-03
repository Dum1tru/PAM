import '../../models/course_model.dart';
import '../repositories/feed_repository.dart';

class GetCourseDetail {
  final FeedRepository repository;

  GetCourseDetail(this.repository);

  Future<CourseDetail> call(String courseId) {
    return repository.getCourseDetail(courseId);
  }
}
