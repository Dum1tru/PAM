import '../../models/course_model.dart';

class DashboardFeed {
  final User user;
  final List<Course> continueWatching;
  final List<Category> categories;
  final List<Course> suggestions;
  final List<Course> topCourses;

  DashboardFeed({
    required this.user,
    required this.continueWatching,
    required this.categories,
    required this.suggestions,
    required this.topCourses,
  });
}
