import 'package:flutter/material.dart';

// Dimensiunile din design-ul Figma
// Folosite ca referinta pentru a face aplicatia responsive
const num FIGMA_DESIGN_WIDTH = 390;     // Latimea din Figma
const num FIGMA_DESIGN_HEIGHT = 844;    // Inaltimea din Figma
const num FIGMA_DESIGN_STATUS_BAR = 0;  // Bara de status

// Extensie pentru a converti valori din Figma in pixeli pentru telefon
extension ResponsiveExtension on num {
  // Obtine latimea ecranului curent
  double get _width => SizeUtils.width;

  // Converteste valoarea din Figma proportional cu latimea ecranului
  // Exemplu: 20.h va fi 20px pe Figma, dar se adapteaza pe telefon
  double get h => ((this * _width) / FIGMA_DESIGN_WIDTH);

  // La fel ca h, folosit pentru dimensiunea fontului
  double get fSize => ((this * _width) / FIGMA_DESIGN_WIDTH);
}

// Extensie pentru operatii cu numere double
extension FormatExtension on double {
  // Rotunjeste numarul la un numar specific de zecimale
  // Exemplu: 3.14159.toDoubleValue(fractionDigits: 2) = 3.14
  double toDoubleValue({int fractionDigits = 2}) {
    return double.parse(this.toStringAsFixed(fractionDigits));
  }

  // Returneaza valoarea daca e mai mare ca 0, altfel returneaza valoarea default
  double isNonZero({num defaultValue = 0.0}) {
    return this > 0 ? this : defaultValue.toDouble();
  }
}

// Tipuri de dispozitive
enum DeviceType {
  mobile,   // Telefon
  tablet,   // Tableta
  desktop   // Desktop
}

// Functie pentru a construi widget-uri responsive
typedef ResponsiveBuild = Widget Function(
    BuildContext context,
    Orientation orientation,
    DeviceType deviceType
    );

// Widget care reconstruieste continutul cand se schimba orientarea
class Sizer extends StatelessWidget {
  const Sizer({Key? key, required this.builder}) : super(key: key);

  // Functia care construieste widget-ul
  final ResponsiveBuild builder;

  @override
  Widget build(BuildContext context) {
    // Detecteaza dimensiunile ecranului
    return LayoutBuilder(builder: (context, constraints) {
      // Detecteaza orientarea (portret/peisaj)
      return OrientationBuilder(builder: (context, orientation) {
        // Seteaza dimensiunile ecranului
        SizeUtils.setScreenSize(constraints, orientation);
        // Construieste widget-ul cu noile dimensiuni
        return builder(context, orientation, SizeUtils.deviceType);
      });
    });
  }
}

// Clasa care pastreaza informatii despre dimensiunile ecranului
class SizeUtils {
  // Constrangerile ecranului (dimensiuni maxime)
  static late BoxConstraints boxConstraints;

  // Orientarea dispozitivului (portret/peisaj)
  static late Orientation orientation;

  // Tipul dispozitivului (telefon/tableta/desktop)
  static late DeviceType deviceType;

  // Inaltimea ecranului
  static late double height;

  // Latimea ecranului
  static late double width;

  // Seteaza dimensiunile ecranului in functie de orientare
  static void setScreenSize(
      BoxConstraints constraints,
      Orientation currentOrientation,
      ) {
    boxConstraints = constraints;
    orientation = currentOrientation;

    // Daca telefonul e in pozitie verticala (portret)
    if (orientation == Orientation.portrait) {
      width = boxConstraints.maxWidth.isNonZero(defaultValue: FIGMA_DESIGN_WIDTH);
      height = boxConstraints.maxHeight.isNonZero();
    }
    // Daca telefonul e in pozitie orizontala (peisaj)
    else {
      width = boxConstraints.maxHeight.isNonZero(defaultValue: FIGMA_DESIGN_WIDTH);
      height = boxConstraints.maxWidth.isNonZero();
    }

    // Implicit setam ca e telefon
    deviceType = DeviceType.mobile;
  }
}