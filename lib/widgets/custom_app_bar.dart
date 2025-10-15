import 'package:flutter/material.dart';
import '../core/app_export.dart';
import './custom_image_view.dart';

// AppBar personalizat pentru aplicatie
// Poate arata mesaj de bun venit, buton inapoi si iconite
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  CustomAppBar({
    Key? key,
    this.title,
    this.userName,
    this.showBackButton,
    this.leadingIcon,
    this.trailingIcon,
    this.onLeadingPressed,
    this.onTrailingPressed,
    this.backgroundColor,
    this.height,
  }) : super(key: key);

  // Textul titlului (optional)
  final String? title;

  // Numele utilizatorului pentru mesajul de bun venit
  final String? userName;

  // Arata sau nu butonul de inapoi
  final bool? showBackButton;

  // Calea catre iconita din stanga
  final String? leadingIcon;

  // Calea catre iconita din dreapta
  final String? trailingIcon;

  // Functie care se executa cand apesi iconita din stanga
  final VoidCallback? onLeadingPressed;

  // Functie care se executa cand apesi iconita din dreapta
  final VoidCallback? onTrailingPressed;

  // Culoarea de fundal a AppBar-ului
  final Color? backgroundColor;

  // Inaltimea personalizata a AppBar-ului
  final double? height;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      // Culoarea de fundal (transparent daca nu e specificata)
      backgroundColor: backgroundColor ?? appTheme.transparentCustom,

      // Fara umbra sub AppBar
      elevation: 0,

      // Nu adauga automat buton inapoi
      automaticallyImplyLeading: false,

      // Inaltimea AppBar-ului
      toolbarHeight: height ?? 44.h,

      // Fara spatiu suplimentar la titlu
      titleSpacing: 0,

      // Continutul AppBar-ului
      title: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Partea stanga (mesaj bun venit sau buton inapoi)
            _buildLeadingWidget(context),

            // Partea dreapta (iconita notificari, etc)
            _buildTrailingWidget(context),
          ],
        ),
      ),
    );
  }

  // Construieste partea stanga a AppBar-ului
  Widget _buildLeadingWidget(BuildContext context) {
    // Daca avem titlu si nume utilizator, arata mesajul de bun venit
    if (title != null && userName != null) {
      return _buildWelcomeText();
    }

    // Daca trebuie sa afisam buton inapoi sau iconita personalizata
    if (showBackButton == true || leadingIcon != null) {
      return _buildLeadingIcon(context);
    }

    // Altfel nu afisam nimic
    return SizedBox.shrink();
  }

  // Creeaza textul de bun venit cu 2 culori diferite
  Widget _buildWelcomeText() {
    return RichText(
      text: TextSpan(
        children: [
          // Prima parte: "Welcome " (culoare normala)
          TextSpan(
            text: title ?? "Welcome ",
            style: TextStyleHelper.instance.title20BoldPlusJakartaSans
                .copyWith(letterSpacing: 1, height: 1.3),
          ),

          // A doua parte: numele utilizatorului (culoare teal)
          TextSpan(
            text: userName ?? "",
            style: TextStyleHelper.instance.title20BoldPlusJakartaSans.copyWith(
                color: appTheme.teal_900,
                letterSpacing: 1,
                height: 1.25
            ),
          ),
        ],
      ),
    );
  }

  // Creeaza iconita din stanga (buton inapoi sau iconita personalizata)
  Widget _buildLeadingIcon(BuildContext context) {
    // Daca nu e specificata iconita, foloseste sageata inapoi
    final iconPath = leadingIcon ?? "assets/images/img_arrow_left.svg";

    return GestureDetector(
      // Cand apesi, executa functia custom sau mergi inapoi
      onTap: onLeadingPressed ?? () => Navigator.of(context).pop(),
      child: CustomImageView(
        imagePath: iconPath,
        height: 24.h,
        width: 24.h,
      ),
    );
  }

  // Creeaza iconita din dreapta (notificari, setari, etc)
  Widget _buildTrailingWidget(BuildContext context) {
    // Daca nu exista iconita, nu afisa nimic
    if (trailingIcon == null) return SizedBox.shrink();

    return GestureDetector(
      // Cand apesi, executa functia specificata
      onTap: onTrailingPressed,
      child: CustomImageView(
        imagePath: trailingIcon!,
        height: 20.h,
        width: 20.h,
      ),
    );
  }

  // Returneaza inaltimea AppBar-ului (necesar pentru PreferredSizeWidget)
  @override
  Size get preferredSize => Size.fromHeight(height ?? 44.h);
}