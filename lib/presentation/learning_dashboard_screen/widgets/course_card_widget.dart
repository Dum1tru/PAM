import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_image_view.dart';

class CourseCardWidget extends StatelessWidget {
  // --- Proprietatile cardului ---
  final String image;          // imaginea cursului
  final String title;          // titlul cursului
  final String institution;    // numele institutiei
  final String rating;         // ratingul cursului (ex. "4.8")
  final double progress;       // progresul cursului (0.0 - 1.0)
  final String progressText;   // text progres (ex. "50% completed")
  final VoidCallback? onTap;   // functie care se apeleaza cand apesi pe card

  CourseCardWidget({
    Key? key,
    required this.image,
    required this.title,
    required this.institution,
    required this.rating,
    required this.progress,
    required this.progressText,
    this.onTap,
  }) : super(key: key);
// bucata de cod unde este continue watching
  @override
  Widget build(BuildContext context) {
    // GestureDetector = permite sa detectezi apasarea pe card
    return GestureDetector(
      onTap: onTap, // ce se intampla cand utilizatorul apasa pe card
      child: Container(
        padding: EdgeInsets.all(4.h), // spatiu interior
        decoration: BoxDecoration(
          border: Border.all(color: appTheme.white_A700, width: 1.h), // contur
          borderRadius: BorderRadius.circular(5.h), // colturile rotunjite
          boxShadow: [
            BoxShadow(
              color: appTheme.white_A700, // umbra
              blurRadius: 4.h,
              offset: Offset(0, 1.h),
            ),
          ],
        ),

        // continutul cardului pe orizontala
        child: Row(
          spacing: 14.h, // spatiu intre imagine si text
          children: [
            // container pentru imagine
            Container(
              width: 86.h,
              height: 58.h,
              child: Stack(
                children: [
                  // imaginea cursului
                  CustomImageView(
                    imagePath: image,
                    width: double.infinity,
                    height: double.infinity,
                    radius: BorderRadius.circular(5.h),
                    fit: BoxFit.cover, // umple spatiul pastrand proportiile
                  ),
                  // strat semi-transparent peste imagine (efect overlay)
                  Container(
                    width: double.infinity,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: appTheme.color590070,
                      borderRadius: BorderRadius.circular(5.h),
                    ),
                  ),
                ],
              ),
            ),

            // zona cu text si progress bar
            Expanded(
              child: Container(
                margin: EdgeInsets.only(top: 8.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start, // aliniere la stanga
                  children: [
                    // titlul cursului
                    Text(
                      title,
                      style: TextStyleHelper.instance.body14BoldPlusJakartaSans,
                    ),

                    // numele institutiei
                    Text(
                      institution,
                      style: TextStyleHelper.instance.label7MediumPlusJakartaSans,
                    ),

                    // rand cu rating si iconita stea
                    Row(
                      children: [
                        CustomImageView(
                          imagePath: ImageConstant.imgStarFill,
                          width: 8.h,
                          height: 8.h,
                        ),
                        SizedBox(width: 4.h),
                        Text(
                          rating,
                          style: TextStyleHelper.instance.label6MediumPlusJakartaSans,
                        ),
                      ],
                    ),

                    // bara de progres
                    Container(
                      margin: EdgeInsets.only(top: 4.h),
                      child: LinearProgressIndicator(
                        value: progress, // valoare intre 0 si 1
                        backgroundColor: appTheme.blue_gray_100,
                        valueColor: AlwaysStoppedAnimation<Color>(appTheme.teal_700),
                        borderRadius: BorderRadius.circular(3.h),
                      ),
                    ),

                    // textul cu procentul progresului
                    Container(
                      margin: EdgeInsets.only(top: 2.h),
                      alignment: Alignment.centerRight, // la dreapta
                      child: Text(
                        progressText,
                        style: TextStyleHelper.instance.label6MediumPlusJakartaSans
                            .copyWith(color: appTheme.gray_600),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
