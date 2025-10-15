

import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_icon_button.dart';
import '../../widgets/custom_image_view.dart';

// Ecranul care arată detaliile unui curs
class CourseDetailScreen extends StatelessWidget {
  CourseDetailScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Structura principală a ecranului
    return Scaffold(
      body: Column(
        children: [
          _buildHeaderSection(context), // partea de sus cu imagine și titlu
          _buildScrollableContent(context), // conținutul derulabil
        ],
      ),
    );
  }

  // ===== SECȚIUNEA DE SUS (Header) =====
  Widget _buildHeaderSection(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 176.h,
      child: Stack(
        children: [
          // Imaginea de fundal
          CustomImageView(
            imagePath: ImageConstant.imgImage2176x390,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          // Gradient peste imagine + conținut
          Container(
            width: double.infinity,
            height: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 10.h),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x97600186), // culoare semitransparentă sus
                  appTheme.teal_900, // culoare mai închisă jos
                ],
              ),
            ),
            child: Column(
              spacing: 34.h,
              children: [
                _buildAppBar(context), // bara de sus cu săgeata „înapoi”
                CustomIconButton(
                  iconPath: ImageConstant.imgVectorTeal70040x40,
                  backgroundColor: appTheme.teal_50,
                  borderRadius: 20.h,
                  height: 40.h,
                  width: 40.h,
                  padding: EdgeInsets.all(10.h),
                  margin: EdgeInsets.only(bottom: 58.h),
                  onPressed: () {}, // acțiune buton (nefolosită)
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ===== APP BAR PERSONALIZAT =====
  Widget _buildAppBar(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Buton înapoi
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: CustomImageView(
              imagePath: ImageConstant.imgArrowLeft,
              width: 24.h,
              height: 24.h,
            ),
          ),
          // Icon de meniu / setări
          Container(
            margin: EdgeInsets.only(right: 2.h),
            child: CustomImageView(
              imagePath: ImageConstant.imgGroup124,
              width: 18.h,
              height: 20.h,
            ),
          ),
        ],
      ),
    );
  }

  // ===== CONȚINUT DERULABIL =====
  Widget _buildScrollableContent(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.only(top: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCourseInfoSection(context), // informații principale despre curs
              _buildCourseDetailsSection(context), // titlu "Course Details"
              _buildDescriptionSection(context), // descrierea cursului
              _buildCourseFeaturesList(context), // listă cu detalii (lectii, timp, certificat)
              _buildSkillsSection(context), // lista de abilități
              _buildEnrollButton(context), // butonul "Enroll Now"
              _buildTrialText(context), // textul cu „7-day trial”
            ],
          ),
        ),
      ),
    );
  }

  // ===== INFORMAȚII CURS =====
  Widget _buildCourseInfoSection(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.h),
      width: double.infinity,
      height: 68.h,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Titlul cursului
          Align(
            alignment: Alignment.topCenter,
            child: Text(
              'Typography and Layout Design',
              style: TextStyleHelper.instance.title21BoldPlusJakartaSans
                  .copyWith(letterSpacing: 1, height: 1.29),
            ),
          ),
          // Numele colegiului
          Align(
            alignment: Alignment.bottomLeft,
            child: Container(
              margin: EdgeInsets.only(bottom: 20.h),
              child: Text(
                'Visual Communication College',
                style: TextStyleHelper.instance.body14MediumPlusJakartaSans
                    .copyWith(height: 1.29),
              ),
            ),
          ),
          // Număr studenți înscriși
          Container(
            margin: EdgeInsets.only(bottom: 4.h),
            child: Row(
              children: [
                CustomImageView(
                  imagePath: ImageConstant.imgVectorTeal70010x12,
                  width: 12.h,
                  height: 10.h,
                ),
                Container(
                  margin: EdgeInsets.only(left: 2.h),
                  child: Text(
                    '3.4k students already enrolled',
                    style: TextStyleHelper.instance.label7MediumPlusJakartaSans
                        .copyWith(height: 1.43),
                  ),
                ),
              ],
            ),
          ),
          // Prețul cursului
          Align(
            alignment: Alignment.bottomRight,
            child: Container(
              margin: EdgeInsets.only(right: 6.h),
              child: Text(
                '35\$',
                style: TextStyleHelper.instance.title21BoldPlusJakartaSans
                    .copyWith(letterSpacing: 1, height: 1.29),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===== TITLU SECȚIUNE =====
  Widget _buildCourseDetailsSection(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 16.h, left: 20.h),
      child: Text(
        'Course Details',
        style: TextStyleHelper.instance.title18BoldPlusJakartaSans
            .copyWith(color: appTheme.teal_700, height: 1.28),
      ),
    );
  }

  // ===== DESCRIERE CURS =====
  Widget _buildDescriptionSection(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 8.h, left: 20.h),
      child: Row(
        children: [
          // Text cu opțiunea de "Read More"
          Expanded(
            child: ReadMoreText(
              'Visual Communication College\'s Typography and Layout Design course explores the art and science of typography and layout composition...',
              trimLines: 3,
              colorClickableText: appTheme.teal_700,
              trimMode: TrimMode.Line,
              trimCollapsedText: '... Read More',
              trimExpandedText: ' Read Less',
              style: TextStyleHelper.instance.label11RegularPlusJakartaSans
                  .copyWith(height: 1.18),
            ),
          ),
          // Icon mic din dreapta
          Container(
            margin: EdgeInsets.only(left: 26.h, bottom: 20.h),
            decoration: BoxDecoration(
              color: appTheme.white_A700,
              borderRadius: BorderRadius.circular(5.h),
            ),
            width: 20.h,
            height: 24.h,
            child: Center(
              child: CustomImageView(
                imagePath: ImageConstant.imgVectorGray600,
                width: 10.h,
                height: 14.h,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===== LISTA DE CARACTERISTICI CURS =====
  Widget _buildCourseFeaturesList(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 24.h, left: 36.h, right: 36.h),
      child: Column(
        spacing: 12.h,
        children: [
          _buildFeatureRow(ImageConstant.imgBookFill, 'Lectures', '50+ Lectures'),
          _buildFeatureRow(ImageConstant.imgTimeFill, 'Learning Time', '4 Weeks'),
          _buildFeatureRow(ImageConstant.imgAwardFill, 'Certification', 'Online Certificate'),
        ],
      ),
    );
  }

  // Un singur rând cu o caracteristică
  Widget _buildFeatureRow(String iconPath, String title, String value) {
    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              CustomImageView(imagePath: iconPath, width: 14.h, height: 14.h),
              Container(
                margin: EdgeInsets.only(left: 10.h),
                child: Text(
                  title,
                  style: TextStyleHelper.instance.body14BoldPlusJakartaSans
                      .copyWith(height: 1.29),
                ),
              ),
            ],
          ),
        ),
        Text(
          value,
          style: TextStyleHelper.instance.body12SemiBoldPlusJakartaSans
              .copyWith(height: 1.33),
        ),
      ],
    );
  }

  // ===== SECȚIUNEA CU ABILITĂȚI =====
  Widget _buildSkillsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Titlu
        Container(
          margin: EdgeInsets.only(top: 22.h, left: 20.h),
          child: Text(
            'Skills',
            style: TextStyleHelper.instance.title18BoldPlusJakartaSans
                .copyWith(color: appTheme.teal_700, height: 1.28),
          ),
        ),
        // Lista de abilități (în „bule”)
        Container(
          margin: EdgeInsets.only(top: 10.h, left: 20.h, right: 30.h),
          child: Wrap(
            spacing: 10.h,
            runSpacing: 10.h,
            children: [
              _buildSkillChip('Typography'),
              _buildSkillChip('Layout composition'),
              _buildSkillChip('Branding'),
              _buildSkillChip('Visual communication'),
              _buildSkillChip('Editorial design'),
            ],
          ),
        ),
      ],
    );
  }

  // Bula individuală pentru o abilitate
  Widget _buildSkillChip(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.h, vertical: 4.h),
      decoration: BoxDecoration(
        border: Border.all(color: appTheme.gray_300),
        borderRadius: BorderRadius.circular(14.h),
      ),
      child: Text(
        text,
        style: TextStyleHelper.instance.body12MediumPlusJakartaSans
            .copyWith(height: 1.33),
      ),
    );
  }

  // BUTON „ENROLL NOW” ---------------------------------------------------
  Widget _buildEnrollButton(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 34.h, left: 36.h), // poziționare similară
      child: CustomButton(
        text: 'Enroll Now',
        onPressed: () {
          // acțiune când se apasă
        },
        width: 320.h, //
        height: 50.h, // inaltimea fixa
        backgroundColor: appTheme.teal_700,
        textColor: appTheme.teal_50,
        borderRadius: 5.h,
        padding: EdgeInsets.all(15.h), // uniform 15px padding
        fontSize: 16.fSize,
        fontWeight: FontWeight.w600,
        isUppercase: true,
      ),
    );
  }


  // TEXT PENTRU „TRIAL GRATUIT” ----------------------------------------
  Widget _buildTrialText(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 18.h, bottom: 28.h),
      alignment: Alignment.center,
      child: Text(
        'Start your 7-day free Trial',
        style: TextStyleHelper.instance.body12RegularPlusJakartaSans.copyWith(
          color: appTheme.gray_600,
          height: 1.33,
          decoration: TextDecoration.underline,
        ),
      ),
    );
  }
}
