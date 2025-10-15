import 'package:flutter/material.dart';
import '../presentation/learning_dashboard_screen/learning_dashboard_screen.dart';
import '../presentation/course_detail_screen/course_detail_screen.dart';
import '../presentation/app_navigation_screen/app_navigation_screen.dart';

// Clasa care gestioneaza toate rutele (paginile) din aplicatie
class AppRoutes {
  static const String learningDashboardScreen = '/learning_dashboard_screen';
  // Ruta pentru pagina cu detalii despre un curs
  static const String courseDetailScreen = '/course_detail_screen';

  // Ruta pentru pagina de navigare
  static const String appNavigationScreen = '/app_navigation_screen';

  // Ruta initiala (prima pagina care se deschide)
  static const String initialRoute = '/';

  // Toate rutele disponibile in aplicatie
  static Map<String, WidgetBuilder> get routes => {
    learningDashboardScreen: (context) => LearningDashboardScreen(),
    courseDetailScreen: (context) => CourseDetailScreen(),
    appNavigationScreen: (context) => AppNavigationScreen(),
    initialRoute: (context) => LearningDashboardScreen()
  };
}