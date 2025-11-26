import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../models/course_model.dart';

class CourseDetailController extends GetxController {
  // Observable variables
  var isLoading = true.obs;
  var courseDetail = Rx<CourseDetail?>(null);

  @override
  void onInit() {
    super.onInit();
    loadCourseDetails();
  }

  // Încarcă detaliile cursului din JSON
  Future<void> loadCourseDetails() async {
    try {
      isLoading(true);

      // Citește fișierul JSON
      final String response =
      await rootBundle.loadString('assets/data/v1.json');
      final data = json.decode(response);

      // Parsează detaliile cursului
      courseDetail.value = CourseDetail.fromJson(data['courseDetails']);

      // Simulăm un delay
      await Future.delayed(Duration(milliseconds: 800));
    } catch (e) {
      print('Error loading course details: $e');
      Get.snackbar(
        'Error',
        'Failed to load course details',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading(false);
    }
  }

  // Funcție pentru enrollment
  void enrollNow() {

  }
}