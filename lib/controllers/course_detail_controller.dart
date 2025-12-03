import 'package:get/get.dart';

import '../models/course_model.dart';
import '../data/datasources/feed_remote_data_source.dart';
import '../data/repositories/feed_repository_impl.dart';
import '../domain/usecases/get_course_detail.dart';

class CourseDetailController extends GetxController {
  var isLoading = false.obs;
  var courseDetail = Rxn<CourseDetail>();

  late final GetCourseDetail _getCourseDetail;

  @override
  void onInit() {
    super.onInit();

    final remoteDataSource = FeedRemoteDataSourceImpl();
    final repository = FeedRepositoryImpl(remoteDataSource);
    _getCourseDetail = GetCourseDetail(repository);

    // Dacă primești id prin Get.arguments, îl folosești
    final String? courseId = Get.arguments is String ? Get.arguments as String : null;
    loadCourseDetail(courseId ?? '1'); // fallback la un id dummy
  }

  Future<void> loadCourseDetail(String courseId) async {
    try {
      isLoading(true);
      final detail = await _getCourseDetail(courseId);
      courseDetail.value = detail;
    } catch (e) {
      print('Error loading course detail: $e');
      Get.snackbar(
        'Error',
        'Failed to load course detail',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading(false);
    }
  }

  void enrollNow() {

  }
}
