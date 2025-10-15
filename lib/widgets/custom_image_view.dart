import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart' show CachedNetworkImage;
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../core/app_export.dart';

// Extensie pentru a detecta tipul imaginii din calea fisierului
extension ImageTypeExtension on String {
  ImageType get imageType {
    // Imagini de pe internet
    if (this.startsWith('http') || this.startsWith('https')) {
      if (this.endsWith('.svg')) {
        return ImageType.networkSvg; // SVG de pe net
      }
      return ImageType.network; // PNG/JPG de pe net
    }
    // Imagini locale
    else if (this.endsWith('.svg')) {
      return ImageType.svg; // SVG local
    } else if (this.startsWith('file://')) {
      return ImageType.file; // Fisier din telefon
    } else {
      return ImageType.png; // PNG/JPG local
    }
  }
}

// Tipuri de imagini suportate
enum ImageType {
  svg,        // SVG local
  png,        // PNG/JPG local
  network,    // PNG/JPG de pe internet
  networkSvg, // SVG de pe internet
  file,       // Fisier din telefon
  unknown     // Necunoscut
}

// Widget personalizat pentru a afisa orice tip de imagine
class CustomImageView extends StatelessWidget {
  CustomImageView({
    this.imagePath,
    this.height,
    this.width,
    this.color,
    this.fit,
    this.alignment,
    this.onTap,
    this.radius,
    this.margin,
    this.border,
    this.placeHolder,
  }) {
    // Daca nu exista cale, foloseste imaginea de eroare
    if (imagePath == null || imagePath!.isEmpty) {
      imagePath = ImageConstant.imgImageNotFound;
    }
  }

  // Calea catre imagine (obligatoriu)
  late String? imagePath;

  // Inaltimea imaginii
  final double? height;

  // Latimea imaginii
  final double? width;

  // Culoarea pentru filtrare (optional)
  final Color? color;

  // Cum se potriveste imaginea in spatiu (cover, contain, etc)
  final BoxFit? fit;

  // Imagine de rezerva daca nu se incarca
  final String? placeHolder;

  // Alinierea imaginii
  final Alignment? alignment;

  // Functie executata cand apesi pe imagine
  final VoidCallback? onTap;

  // Spatiul exterior al imaginii
  final EdgeInsetsGeometry? margin;

  // Rotunjirea colturilor
  final BorderRadius? radius;

  // Bordura imaginii
  final BoxBorder? border;

  @override
  Widget build(BuildContext context) {
    // Daca exista aliniere, aplica-o
    return alignment != null
        ? Align(alignment: alignment!, child: _buildWidget())
        : _buildWidget();
  }

  // Construieste widget-ul principal
  Widget _buildWidget() {
    return Padding(
      padding: margin ?? EdgeInsets.zero,
      child: InkWell(
        onTap: onTap, // Face imaginea apasabila
        child: _buildCircleImage(),
      ),
    );
  }

  // Adauga colturi rotunjite daca e necesar
  _buildCircleImage() {
    if (radius != null) {
      return ClipRRect(
        borderRadius: radius ?? BorderRadius.zero,
        child: _buildImageWithBorder(),
      );
    } else {
      return _buildImageWithBorder();
    }
  }

  // Adauga bordura daca e necesar
  _buildImageWithBorder() {
    if (border != null) {
      return Container(
        decoration: BoxDecoration(
          border: border,
          borderRadius: radius,
        ),
        child: _buildImageView(),
      );
    } else {
      return _buildImageView();
    }
  }

  // Construieste imaginea in functie de tip
  Widget _buildImageView() {
    switch (imagePath!.imageType) {
    // SVG local din assets
      case ImageType.svg:
        return Container(
          height: height,
          width: width,
          child: SvgPicture.asset(
            imagePath!,
            height: height,
            width: width,
            fit: fit ?? BoxFit.contain,
            colorFilter: this.color != null
                ? ColorFilter.mode(
                this.color ?? appTheme.transparentCustom,
                BlendMode.srcIn
            )
                : null,
          ),
        );

    // Fisier din telefon
      case ImageType.file:
        return Image.file(
          File(imagePath!),
          height: height,
          width: width,
          fit: fit ?? BoxFit.cover,
          color: color,
        );

    // SVG de pe internet
      case ImageType.networkSvg:
        return SvgPicture.network(
          imagePath!,
          height: height,
          width: width,
          fit: fit ?? BoxFit.contain,
          colorFilter: this.color != null
              ? ColorFilter.mode(
              this.color ?? appTheme.transparentCustom,
              BlendMode.srcIn
          )
              : null,
        );

    // Imagine de pe internet (PNG/JPG)
      case ImageType.network:
        return CachedNetworkImage(
          height: height,
          width: width,
          fit: fit,
          imageUrl: imagePath!,
          color: color,

          // Arata loading cand se incarca imaginea
          placeholder: (context, url) => Container(
            height: 30,
            width: 30,
            child: LinearProgressIndicator(
              color: appTheme.grey200,
              backgroundColor: appTheme.grey100,
            ),
          ),

          // Arata imagine de eroare daca nu se incarca
          errorWidget: (context, url, error) => Image.asset(
            placeHolder ?? ImageConstant.imgImageNotFound,
            height: height,
            width: width,
            fit: fit ?? BoxFit.cover,
          ),
        );

    // Imagine locala din assets (PNG/JPG)
      case ImageType.png:
      default:
        return Image.asset(
          imagePath!,
          height: height,
          width: width,
          fit: fit ?? BoxFit.cover,
          color: color,
        );
    }
  }
}