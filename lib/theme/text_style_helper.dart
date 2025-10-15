import 'package:flutter/material.dart';
import '../core/app_export.dart';

/// A helper class for managing text styles in the application
class TextStyleHelper {
  static TextStyleHelper? _instance;

  TextStyleHelper._();

  static TextStyleHelper get instance {
    _instance ??= TextStyleHelper._();
    return _instance!;
  }

  // Title Styles
  // Medium text styles for titles and subtitles

  TextStyle get title21BoldPlusJakartaSans => TextStyle(
    fontSize: 21.fSize,
    fontWeight: FontWeight.w700,
    fontFamily: 'Plus Jakarta Sans',
    color: appTheme.teal_900,
  );

  TextStyle get title20RegularRoboto => TextStyle(
    fontSize: 20.fSize,
    fontWeight: FontWeight.w400,
    fontFamily: 'Roboto',
  );

  TextStyle get title20BoldPlusJakartaSans => TextStyle(
    fontSize: 20.fSize,
    fontWeight: FontWeight.w700,
    fontFamily: 'Plus Jakarta Sans',
    color: appTheme.black_900,
  );

  TextStyle get title18BoldPlusJakartaSans => TextStyle(
    fontSize: 18.fSize,
    fontWeight: FontWeight.w700,
    fontFamily: 'Plus Jakarta Sans',
    color: appTheme.teal_900,
  );

  // Body Styles
  // Standard text styles for body content

  TextStyle get body14MediumPlusJakartaSans => TextStyle(
    fontSize: 14.fSize,
    fontWeight: FontWeight.w500,
    fontFamily: 'Plus Jakarta Sans',
    color: appTheme.teal_700,
  );

  TextStyle get body14BoldPlusJakartaSans => TextStyle(
    fontSize: 14.fSize,
    fontWeight: FontWeight.w700,
    fontFamily: 'Plus Jakarta Sans',
    color: appTheme.teal_900,
  );

  TextStyle get body12SemiBoldPlusJakartaSans => TextStyle(
    fontSize: 12.fSize,
    fontWeight: FontWeight.w600,
    fontFamily: 'Plus Jakarta Sans',
    color: appTheme.gray_600,
  );

  TextStyle get body12MediumPlusJakartaSans => TextStyle(
    fontSize: 12.fSize,
    fontWeight: FontWeight.w500,
    fontFamily: 'Plus Jakarta Sans',
    color: appTheme.teal_900,
  );

  TextStyle get body12RegularPlusJakartaSans => TextStyle(
    fontSize: 12.fSize,
    fontWeight: FontWeight.w400,
    fontFamily: 'Plus Jakarta Sans',
    color: appTheme.blue_gray_400,
  );

  // Label Styles
  // Small text styles for labels, captions, and hints

  TextStyle get label11RegularPlusJakartaSans => TextStyle(
    fontSize: 11.fSize,
    fontWeight: FontWeight.w400,
    fontFamily: 'Plus Jakarta Sans',
    color: appTheme.gray_600,
  );

  TextStyle get label11SemiBoldPlusJakartaSans => TextStyle(
    fontSize: 11.fSize,
    fontWeight: FontWeight.w600,
    fontFamily: 'Plus Jakarta Sans',
    color: appTheme.teal_900,
  );

  TextStyle get label10RegularPlusJakartaSans => TextStyle(
    fontSize: 10.fSize,
    fontWeight: FontWeight.w400,
    fontFamily: 'Plus Jakarta Sans',
    color: appTheme.gray_600,
  );

  TextStyle get label8MediumPlusJakartaSans => TextStyle(
    fontSize: 8.fSize,
    fontWeight: FontWeight.w500,
    fontFamily: 'Plus Jakarta Sans',
    color: appTheme.gray_600,
  );

  TextStyle get label7MediumPlusJakartaSans => TextStyle(
    fontSize: 7.fSize,
    fontWeight: FontWeight.w500,
    fontFamily: 'Plus Jakarta Sans',
    color: appTheme.teal_700,
  );

  TextStyle get label6MediumPlusJakartaSans => TextStyle(
    fontSize: 6.fSize,
    fontWeight: FontWeight.w500,
    fontFamily: 'Plus Jakarta Sans',
    color: appTheme.teal_700,
  );

  // Other Styles
  // Miscellaneous text styles without specified font size

  TextStyle get bodyTextPlusJakartaSans => TextStyle(
    fontFamily: 'Plus Jakarta Sans',
  );
}
