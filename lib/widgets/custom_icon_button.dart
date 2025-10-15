import 'package:flutter/material.dart';
import '../core/app_export.dart';
import './custom_image_view.dart';

// Buton cu iconita personalizat
// Folosit pentru butoane mici cu imagini (inapoi, notificari, setari, etc)
class CustomIconButton extends StatelessWidget {
  CustomIconButton({
    Key? key,
    required this.iconPath,
    this.onPressed,
    this.backgroundColor,
    this.borderRadius,
    this.padding,
    this.margin,
    this.height,
    this.width,
    this.iconSize,
  }) : super(key: key);

  // Calea catre fisierul cu iconita (SVG, PNG, etc) - obligatoriu
  final String iconPath;

  // Functia care se executa cand apesi butonul
  final VoidCallback? onPressed;

  // Culoarea de fundal a butonului
  final Color? backgroundColor;

  // Rotunjirea colturilor
  final double? borderRadius;

  // Spatiul interior (intre iconita si marginea butonului)
  final EdgeInsetsGeometry? padding;

  // Spatiul exterior (distanta fata de alte elemente)
  final EdgeInsetsGeometry? margin;

  // Inaltimea butonului
  final double? height;

  // Latimea butonului
  final double? width;

  // Dimensiunea iconiței
  final double? iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      // Dimensiunile butonului (40x40 daca nu e specificat)
      height: height ?? 40.h,
      width: width ?? 40.h,

      // Spatiul exterior
      margin: margin ?? EdgeInsets.zero,

      // Stilul containerului (fundal si colturi rotunjite)
      decoration: BoxDecoration(
        color: backgroundColor ?? appTheme.grey200, // Gri deschis implicit
        borderRadius: BorderRadius.circular(borderRadius ?? 8.h),
      ),

      // Butonul cu iconita
      child: IconButton(
        // Functia executata la apasare
        onPressed: onPressed,

        // Spatiul interior
        padding: padding ?? EdgeInsets.all(8.h),

        // Raza efectului de unda cand apesi (jumatate din inaltime)
        splashRadius: (height ?? 40.h) / 2,

        // Iconita afisata
        icon: CustomImageView(
          imagePath: iconPath,
          height: iconSize ?? 20.h, // Dimensiunea iconiței (20 implicit)
          width: iconSize ?? 20.h,
          fit: BoxFit.contain, // Iconita se potriveste in spatiu fara deformare
        ),
      ),
    );
  }
}