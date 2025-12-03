import '../../domain/entities/dashboard_feed.dart';
import '../../domain/repositories/feed_repository.dart';
import '../../models/course_model.dart';
import '../datasources/feed_remote_data_source.dart';

class FeedRepositoryImpl implements FeedRepository {
  final FeedRemoteDataSource remoteDataSource;

  FeedRepositoryImpl(this.remoteDataSource);

  @override
  Future<DashboardFeed> getDashboardFeed() async {
    final jsonMap = await remoteDataSource.getFeedJson();

    final user = User.fromJson(jsonMap['user'] ?? {});

    final continueWatching = (jsonMap['continueWatching'] as List? ?? [])
        .map((e) => Course.fromJson(e))
        .toList();

    final categories = (jsonMap['categories'] as List? ?? [])
        .map((e) => Category.fromJson(e))
        .toList();

    final suggestions = (jsonMap['suggestions'] as List? ?? [])
        .map((e) => Course.fromJson(e))
        .toList();

    final topCourses = (jsonMap['topCourses'] as List? ?? [])
        .map((e) => Course.fromJson(e))
        .toList();

    return DashboardFeed(
      user: user,
      continueWatching: continueWatching,
      categories: categories,
      suggestions: suggestions,
      topCourses: topCourses,
    );
  }

  @override
  Future<CourseDetail> getCourseDetail(String courseId) async {
    final jsonMap = await remoteDataSource.getCourseDetailJson(courseId);

    // API-ul returnează: { "course": { ... } }
    if (jsonMap.containsKey('course')) {
      return CourseDetail.fromJson(jsonMap['course']);
    }

    // fallback pentru siguranță
    return CourseDetail.fromJson(jsonMap);
  }
}
