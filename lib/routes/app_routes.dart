import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../presentation/learning_dashboard_screen/learning_dashboard_screen.dart';
import '../presentation/course_detail_screen/course_detail_screen.dart';
import '../presentation/app_navigation_screen/app_navigation_screen.dart';
import '../controllers/dashboard_controller.dart';
import '../controllers/course_detail_controller.dart';

class AppRoutes {
  static const String learningDashboardScreen = '/learning_dashboard_screen';
  static const String courseDetailScreen = '/course_detail_screen';
  static const String appNavigationScreen = '/app_navigation_screen';
  static const String initialRoute = '/';

  // GetPages pentru GetX routing cu binding-uri
  static List<GetPage> pages = [
    GetPage(
      name: initialRoute,
      page: () => LearningDashboardScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut<DashboardController>(() => DashboardController());
      }),
    ),
    GetPage(
      name: learningDashboardScreen,
      page: () => LearningDashboardScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut<DashboardController>(() => DashboardController());
      }),
    ),
    GetPage(
      name: courseDetailScreen,
      page: () => CourseDetailScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut<CourseDetailController>(() => CourseDetailController());
      }),
    ),
    GetPage(
      name: appNavigationScreen,
      page: () => AppNavigationScreen(),
    ),
  ];

  // Păstrăm și routes pentru compatibilitate (dacă e necesar)
  static Map<String, WidgetBuilder> get routes => {
    learningDashboardScreen: (context) => LearningDashboardScreen(),
    courseDetailScreen: (context) => CourseDetailScreen(),
    appNavigationScreen: (context) => AppNavigationScreen(),
    initialRoute: (context) => LearningDashboardScreen()
  };
}