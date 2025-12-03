import 'package:get/get.dart';

import '../models/course_model.dart';
import '../data/datasources/feed_remote_data_source.dart';
import '../data/repositories/feed_repository_impl.dart';
import '../domain/entities/dashboard_feed.dart';
import '../domain/usecases/get_dashboard_feed.dart';

class DashboardController extends GetxController {
  // Observable variables
  var isLoading = true.obs;
  var user = Rx<User?>(null);
  var continueWatchingCourses = <Course>[].obs;
  var categories = <Category>[].obs;
  var suggestions = <Course>[].obs;
  var topCourses = <Course>[].obs;

  late final GetDashboardFeed _getDashboardFeed;

  @override
  void onInit() {
    super.onInit();

    // Wiring simplu: Presentation -> Domain -> Data
    final remoteDataSource = FeedRemoteDataSourceImpl();
    final repository = FeedRepositoryImpl(remoteDataSource);
    _getDashboardFeed = GetDashboardFeed(repository);

    loadData();
  }

  Future<void> loadData() async {
    try {
      isLoading(true);

      final DashboardFeed feed = await _getDashboardFeed();

      user.value = feed.user;
      continueWatchingCourses.assignAll(feed.continueWatching);
      categories.assignAll(feed.categories);
      suggestions.assignAll(feed.suggestions);
      topCourses.assignAll(feed.topCourses);
    } catch (e) {
      print('Error loading data from API: $e');
      Get.snackbar(
        'Error',
        'Failed to load data from server',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading(false);
    }
  }

  Future<void> refreshData() async {
    await loadData();
  }
}
