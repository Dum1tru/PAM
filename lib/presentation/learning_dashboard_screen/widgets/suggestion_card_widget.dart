import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_image_view.dart';

class SuggestionCardWidget extends StatelessWidget {
  // --- Proprietatile cardului ---
  final String image;          // imaginea cursului
  final String title;          // titlul cursului
  final String institution;    // numele institutiei
  final String rating;         // rating-ul (ex. "4.7")
  final String bookmarkIcon;   // icon pentru butonul de bookmark
  final VoidCallback? onTap;          // actiune cand apesi pe card
  final VoidCallback? onBookmarkTap;  // actiune cand apesi pe butonul bookmark

  SuggestionCardWidget({
    Key? key,
    required this.image,
    required this.title,
    required this.institution,
    required this.rating,
    required this.bookmarkIcon,
    this.onTap,
    this.onBookmarkTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // GestureDetector = detecteaza click/tap pe card
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 130.h, // latimea cardului
        child: Column(
          spacing: 2.h, // spatiu intre elementele din coloana
          crossAxisAlignment: CrossAxisAlignment.start, // aliniere la stanga
          children: [
            // -------------------
            // IMAGINEA CARDULUI + BUTON BOOKMARK
            // -------------------
            Container(
              width: double.infinity,
              height: 92.h,
              child: Stack(
                children: [
                  // imaginea cursului
                  CustomImageView(
                    imagePath: image,
                    width: double.infinity,
                    height: double.infinity,
                    radius: BorderRadius.circular(5.h),
                    fit: BoxFit.cover, // imaginea acopera complet containerul
                  ),

                  // butonul bookmark pozitionat in coltul din dreapta sus
                  Align(
                    alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: onBookmarkTap, // actiune la click pe bookmark
                      child: Container(
                        margin: EdgeInsets.only(top: 4.h, right: 4.h),
                        width: 20.h,
                        height: 24.h,
                        decoration: BoxDecoration(
                          color: appTheme.color99FFFF, // fundal semi-transparent
                          borderRadius: BorderRadius.circular(5.h),
                        ),
                        child: Center(
                          child: CustomImageView(
                            imagePath: bookmarkIcon, // iconita bookmark
                            width: 10.h,
                            height: 14.h,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // -------------------
            // TEXTUL TITLULUI CURSULUI
            // -------------------
            Text(
              title,
              style: TextStyleHelper.instance.label11SemiBoldPlusJakartaSans,
              maxLines: 2,                // maxim 2 randuri
              overflow: TextOverflow.ellipsis, // pune "..." daca textul e prea lung
            ),

            // -------------------
            // NUMELE INSTITUTIEI
            // -------------------
            Text(
              institution,
              style: TextStyleHelper.instance.label8MediumPlusJakartaSans,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            // -------------------
            // RATING CU ICONITA STEA
            // -------------------
            Row(
              children: [
                CustomImageView(
                  imagePath: ImageConstant.imgStarFillTeal900,
                  width: 10.h,
                  height: 10.h,
                ),
                SizedBox(width: 2.h), // spatiu intre stea si rating
                Text(
                  rating,
                  style: TextStyleHelper.instance.label6MediumPlusJakartaSans
                      .copyWith(color: appTheme.teal_900),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
