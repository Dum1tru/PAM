import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../models/course_model.dart';

class DashboardController extends GetxController {
  // Observable variables - se actualizează automat UI-ul când se schimbă
  var isLoading = true.obs;
  var user = Rx<User?>(null);
  var continueWatchingCourses = <Course>[].obs;
  var categories = <Category>[].obs;
  var suggestions = <Course>[].obs;
  var topCourses = <Course>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadData(); // Încarcă datele când controller-ul se inițializează
  }

  // Funcție asincronă pentru încărcarea datelor din JSON
  Future<void> loadData() async {
    try {
      isLoading(true); // Setează loading = true

      // Citește fișierul JSON din assets
      final String response =
      await rootBundle.loadString('assets/data/v1.json');
      final data = json.decode(response);

      // Parsează datele și le stochează în variabilele observable
      user.value = User.fromJson(data['user']);

      continueWatchingCourses.value = (data['continueWatching'] as List)
          .map((course) => Course.fromJson(course))
          .toList();

      categories.value = (data['categories'] as List)
          .map((category) => Category.fromJson(category))
          .toList();

      suggestions.value = (data['suggestions'] as List)
          .map((course) => Course.fromJson(course))
          .toList();

      topCourses.value = (data['topCourses'] as List)
          .map((course) => Course.fromJson(course))
          .toList();

      // Simulăm un delay de 1 secundă pentru a vedea loading-ul
      await Future.delayed(Duration(seconds: 1));
    } catch (e) {
      print('Error loading data: $e');
      Get.snackbar(
        'Error',
        'Failed to load data',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading(false); // Setează loading = false
    }
  }

  // Funcție pentru refresh
  Future<void> refreshData() async {
    await loadData();
  }
}