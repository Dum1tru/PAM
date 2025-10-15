import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'core/app_export.dart';

// Cheie globală pentru a afișa mesaje (Snackbar-uri) în toată aplicația
var globalMessengerKey = GlobalKey<ScaffoldMessengerState>();

void main() {
  // Inițializează Flutter înainte de a rula aplicația
  WidgetsFlutterBinding.ensureInitialized();

  // Blochează orientarea ecranului doar în modul portret (vertical)
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp
  ]);

  // Pornește aplicația
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Sizer ajută la design responsive (adaptarea la diferite dimensiuni de ecran)
    return Sizer(
      builder: (context, orientation, deviceType) {
        return MaterialApp(
          // Titlul aplicației
          title: 'labdoi',

          // Ascunde banner-ul de debug din colțul ecranului
          debugShowCheckedModeBanner: false,

          // Ruta inițială (prima pagină care se deschide)
          initialRoute: AppRoutes.initialRoute,

          // Toate rutele (paginile) disponibile în aplicație
          routes: AppRoutes.routes,

          // Builder personalizat pentru a fixa dimensiunea textului
          // Împiedică textul să se mărească/micșoreze cu setările sistemului
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: TextScaler.linear(1.0), // Text fix la 100%
              ),
              child: child!,
            );
          },
        );
      },
    );
  }
}