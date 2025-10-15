import 'package:flutter/material.dart';
import '../core/app_export.dart';
import './custom_image_view.dart';

// Bara de cautare personalizata
// Folosita pentru a cauta cursuri, articole, etc.
class CustomSearchView extends StatelessWidget {
  CustomSearchView({
    Key? key,
    this.controller,
    this.placeholder,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
    this.searchIconPath,
    this.margin,
    this.padding,
    this.borderRadius,
    this.borderColor,
    this.backgroundColor,
    this.textStyle,
    this.placeholderStyle,
    this.enabled = true,
  }) : super(key: key);

  // Controller pentru a citi si controla textul introdus
  final TextEditingController? controller;

  // Textul de ghidare (ex: "Search courses...")
  final String? placeholder;

  // Functie pentru validarea textului introdus
  final String? Function(String?)? validator;

  // Functie care se executa la fiecare schimbare de text
  final Function(String)? onChanged;

  // Functie care se executa cand apesi Enter/Search
  final Function(String)? onFieldSubmitted;

  // Calea catre iconita de cautare
  final String? searchIconPath;

  // Spatiul exterior al barei de cautare
  final EdgeInsets? margin;

  // Spatiul interior (intre text si margini)
  final EdgeInsets? padding;

  // Rotunjirea colturilor
  final double? borderRadius;

  // Culoarea bordurii
  final Color? borderColor;

  // Culoarea de fundal
  final Color? backgroundColor;

  // Stilul textului introdus
  final TextStyle? textStyle;

  // Stilul textului de ghidare (placeholder)
  final TextStyle? placeholderStyle;

  // Bara de cautare este activa sau blocata
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Container(
      // Spatiul exterior (20 de la margini implicit)
      margin: margin ?? EdgeInsets.symmetric(horizontal: 20.h),

      child: TextFormField(
        // Controller pentru text
        controller: controller,

        // Functie de validare
        validator: validator,

        // Cand se schimba textul
        onChanged: onChanged,

        // Cand apesi Enter
        onFieldSubmitted: onFieldSubmitted,

        // Tipul de tastatura (text normal)
        keyboardType: TextInputType.text,

        // Activa sau blocata
        enabled: enabled,

        // Stilul textului introdus
        style: textStyle ?? TextStyleHelper.instance.body12RegularPlusJakartaSans,

        // Stilizarea campului de cautare
        decoration: InputDecoration(
          // Textul de ghidare
          hintText: placeholder ?? "Search ",

          // Stilul textului de ghidare
          hintStyle: placeholderStyle ??
              TextStyleHelper.instance.body12RegularPlusJakartaSans,

          // Iconita de cautare din dreapta
          suffixIcon: Container(
            padding: EdgeInsets.all(14.h),
            child: CustomImageView(
              imagePath: searchIconPath ?? ImageConstant.imgSearch,
              height: 14.h,
              width: 14.h,
              fit: BoxFit.contain,
            ),
          ),

          // Culoarea de fundal
          filled: true,
          fillColor: backgroundColor ?? appTheme.transparentCustom,

          // Spatiul interior
          contentPadding: padding ?? EdgeInsets.only(
            top: 6.h,
            right: 28.h,
            bottom: 6.h,
            left: 14.h,
          ),

          // Bordura normala
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 14.h),
            borderSide: BorderSide(
              color: borderColor ?? Color(0xFFD9D9D9),
              width: 1.h,
            ),
          ),

          // Bordura cand campul nu e selectat
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 14.h),
            borderSide: BorderSide(
              color: borderColor ?? Color(0xFFD9D9D9),
              width: 1.h,
            ),
          ),

          // Bordura cand campul e selectat (apesi pe el)
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 14.h),
            borderSide: BorderSide(
              color: borderColor ?? Color(0xFFD9D9D9),
              width: 1.h,
            ),
          ),

          // Bordura cand exista eroare de validare
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 14.h),
            borderSide: BorderSide(
              color: appTheme.redCustom,
              width: 1.h,
            ),
          ),

          // Bordura cand e selectat si are eroare
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 14.h),
            borderSide: BorderSide(
              color: appTheme.redCustom,
              width: 1.h,
            ),
          ),
        ),
      ),
    );
  }
}