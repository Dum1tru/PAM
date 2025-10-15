import 'package:flutter/material.dart';
import '../core/app_export.dart';

// Buton personalizat reutilizabil
// Poti schimba culoarea, dimensiunea, textul, etc.
class CustomButton extends StatelessWidget {
  CustomButton({
    Key? key,
    required this.text,
    this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
    this.padding,
    this.margin,
    this.width,
    this.height,
    this.fontSize,
    this.fontWeight,
    this.isUppercase,
  }) : super(key: key);

  // Textul afisat pe buton (obligatoriu)
  final String text;

  // Functia care se executa cand apesi butonul
  final VoidCallback? onPressed;

  // Culoarea de fundal a butonului
  final Color? backgroundColor;

  // Culoarea textului
  final Color? textColor;

  // Rotunjirea colturilor butonului
  final double? borderRadius;

  // Spatiul interior al butonului (intre text si margine)
  final EdgeInsets? padding;

  // Spatiul exterior al butonului (distanta fata de alte elemente)
  final EdgeInsets? margin;

  // Latimea butonului
  final double? width;

  // Inaltimea butonului
  final double? height;

  // Dimensiunea fontului textului
  final double? fontSize;

  // Grosimea fontului (bold, normal, etc)
  final FontWeight? fontWeight;

  // Transforma textul in majuscule (CAPS LOCK)
  final bool? isUppercase;

  @override
  Widget build(BuildContext context) {
    return Container(
      // Dimensiunile butonului
      width: width,
      height: height ?? 45.h, // Daca nu e specificata, foloseste 45
      margin: margin ?? EdgeInsets.zero, // Fara margine daca nu e specificata

      child: ElevatedButton(
        // Functia executata la apasare
        onPressed: onPressed,

        // Stilul butonului
        style: ElevatedButton.styleFrom(
          // Culoarea de fundal (teal daca nu e specificata)
          backgroundColor: backgroundColor ?? Color(0xFF00707E),

          // Spatiul interior al butonului
          padding: padding ?? EdgeInsets.symmetric(
            horizontal: 30.h,
            vertical: 12.h,
          ),

          // Forma butonului cu colturi rotunjite
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 5.h),
          ),

          // Fara umbra sub buton
          elevation: 0,
        ),

        // Textul butonului
        child: Text(
          // Daca isUppercase e true, transforma textul in majuscule
          (isUppercase ?? true) ? text.toUpperCase() : text,

          // Stilul textului
          style: TextStyleHelper.instance.bodyTextPlusJakartaSans.copyWith(
            color: textColor ?? Color(0xFFD9EFF2), // Culoare alb-albastru daca nu e specificata
          ),
        ),
      ),
    );
  }
}