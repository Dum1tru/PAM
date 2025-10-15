import 'package:flutter/material.dart';

// Tema curenta a aplicatiei (implicit: lightCode)
String _appTheme = "lightCode";

// Obtine culorile temei curente
LightCodeColors get appTheme => ThemeHelper().themeColor();

// Obtine tema completa (ThemeData) pentru aplicatie
ThemeData get theme => ThemeHelper().themeData();

// Clasa care gestioneaza temele si culorile aplicatiei
class ThemeHelper {
  // Lista cu toate culorile personalizate disponibile
  Map<String, LightCodeColors> _supportedCustomColor = {
    'lightCode': LightCodeColors()
  };

  // Lista cu toate schemele de culori disponibile
  Map<String, ColorScheme> _supportedColorScheme = {
    'lightCode': ColorSchemes.lightCodeColorScheme
  };

  // Schimba tema aplicatiei
  void changeTheme(String _newTheme) {
    _appTheme = _newTheme;
  }

  // Returneaza culorile pentru tema curenta
  LightCodeColors _getThemeColors() {
    return _supportedCustomColor[_appTheme] ?? LightCodeColors();
  }

  // Returneaza datele complete ale temei curente
  ThemeData _getThemeData() {
    var colorScheme =
        _supportedColorScheme[_appTheme] ?? ColorSchemes.lightCodeColorScheme;
    return ThemeData(
      visualDensity: VisualDensity.standard,
      colorScheme: colorScheme,
    );
  }

  // Metoda publica pentru a obtine culorile
  LightCodeColors themeColor() => _getThemeColors();

  // Metoda publica pentru a obtine tema
  ThemeData themeData() => _getThemeData();
}

// Schema de culori pentru tema light
class ColorSchemes {
  static final lightCodeColorScheme = ColorScheme.light();
}

// Toate culorile folosite in aplicatie
class LightCodeColors {
  // Culori principale
  Color get black_900 => Color(0xFF000000);           // Negru
  Color get white_A700 => Color(0xFFFFFFFF);          // Alb

  // Culori teal (verde-albastru) - culoarea principala a aplicatiei
  Color get teal_900 => Color(0xFF00434C);            // Teal inchis
  Color get teal_700 => Color(0xFF00707E);            // Teal mediu
  Color get teal_50 => Color(0xFFD9EFF2);             // Teal deschis

  // Culori gri
  Color get blue_gray_400 => Color(0xFF898787);       // Gri mediu
  Color get gray_400 => Color(0xFFB1B1B1);            // Gri deschis
  Color get blue_gray_100 => Color(0xFFD9D9D9);       // Gri foarte deschis
  Color get gray_600 => Color(0xFF6C6C6C);            // Gri inchis
  Color get gray_300 => Color(0xFFDDDDDD);            // Gri deschis

  // Culori speciale
  Color get cyan_800_60 => Color(0x60018697);         // Cyan cu transparenta

  // Culori utilitare
  Color get transparentCustom => Colors.transparent;   // Transparent
  Color get greyCustom => Colors.grey;                // Gri standard
  Color get redCustom => Colors.red;                  // Rosu pentru erori

  // Culori cu transparenta personalizata
  Color get color976001 => Color(0x97600186);         // Mov cu transparenta
  Color get color3F0000 => Color(0x3F000000);         // Negru cu transparenta
  Color get color590070 => Color(0x5900707E);         // Teal cu transparenta
  Color get color99FFFF => Color(0x99FFFFFF);         // Alb cu transparenta

  // Nuante de gri predefinite
  Color get grey200 => Colors.grey.shade200;          // Gri foarte deschis
  Color get grey100 => Colors.grey.shade100;          // Gri extrem de deschis
}