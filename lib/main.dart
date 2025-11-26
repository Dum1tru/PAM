import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'core/app_export.dart';

// Cheie globală pentru Snackbar-uri
var globalMessengerKey = GlobalKey<ScaffoldMessengerState>();

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Blochează orientarea în portret
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) {
        // Schimbăm MaterialApp cu GetMaterialApp pentru GetX
        return GetMaterialApp(
          title: 'labdoi',
          debugShowCheckedModeBanner: false,

          // Ruta inițială
          initialRoute: AppRoutes.initialRoute,

          // Rutele aplicației (păstrăm acelea existente)
          getPages: AppRoutes.pages,

          // Builder pentru text scaling fix
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: TextScaler.linear(1.0),
              ),
              child: child!,
            );
          },
        );
      },
    );
  }
}