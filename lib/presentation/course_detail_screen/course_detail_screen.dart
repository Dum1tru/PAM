import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:readmore/readmore.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_icon_button.dart';
import '../../widgets/custom_image_view.dart';
import '../../controllers/course_detail_controller.dart';
import '../../models/course_model.dart';

class CourseDetailScreen extends StatelessWidget {
  CourseDetailScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final CourseDetailController controller = Get.find<CourseDetailController>();

    return Scaffold(
      body: Obx(() {
        // Loading indicator
        if (controller.isLoading.value) {
          return Center(
            child: CircularProgressIndicator(
              color: appTheme.teal_700,
            ),
          );
        }

        // Verificăm dacă datele au fost încărcate
        if (controller.courseDetail.value == null) {
          return const Center(
            child: Text('No course details available'),
          );
        }

        final CourseDetail course = controller.courseDetail.value!;

        return Column(
          children: [
            _buildHeaderSection(context, course),
            _buildScrollableContent(context, course, controller),
          ],
        );
      }),
    );
  }

  // HEADER SECTION – acum folosește thumbnail-ul din API
  Widget _buildHeaderSection(BuildContext context, CourseDetail course) {
    return SizedBox(
      width: double.infinity,
      height: 176.h,
      child: Stack(
        children: [
          // Imagine din API (thumbnail)
          Positioned.fill(
            child: course.thumbnail.isNotEmpty
                ? CachedNetworkImage(
              imageUrl: course.thumbnail,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                color: appTheme.teal_900,
              ),
              errorWidget: (context, url, error) => CustomImageView(
                imagePath: ImageConstant.imgImage2176x390,
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              ),
            )
                : CustomImageView(
              imagePath: ImageConstant.imgImage2176x390,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          // Gradient + conținut
          Container(
            width: double.infinity,
            height: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 10.h),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  const Color(0x97600186),
                  appTheme.teal_900,
                ],
              ),
            ),
            child: Column(
              spacing: 34.h,
              children: [
                _buildAppBar(context),
                CustomIconButton(
                  iconPath: ImageConstant.imgVectorTeal70040x40,
                  backgroundColor: appTheme.teal_50,
                  borderRadius: 20.h,
                  height: 40.h,
                  width: 40.h,
                  padding: EdgeInsets.all(10.h),
                  margin: EdgeInsets.only(bottom: 58.h),
                  onPressed: () {
                    // aici ai putea porni previewVideo folosind course.previewVideo
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // APP BAR
  Widget _buildAppBar(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => Get.back(),
            child: CustomImageView(
              imagePath: ImageConstant.imgArrowLeft,
              width: 24.h,
              height: 24.h,
            ),
          ),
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

  // SCROLLABLE CONTENT
  Widget _buildScrollableContent(
      BuildContext context,
      CourseDetail course,
      CourseDetailController controller,
      ) {
    return Expanded(
      child: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.only(top: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCourseInfoSection(context, course),
              _buildCourseDetailsSection(context),
              _buildDescriptionSection(context, course),
              _buildCourseFeaturesList(context, course),
              _buildSkillsSection(context, course),
              _buildEnrollButton(context, controller),
              _buildTrialText(context),
            ],
          ),
        ),
      ),
    );
  }

  // COURSE INFO
  Widget _buildCourseInfoSection(BuildContext context, CourseDetail course) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.h),
      width: double.infinity,
      height: 68.h,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: Text(
              course.title,
              textAlign: TextAlign.center,
              style: TextStyleHelper.instance.title21BoldPlusJakartaSans
                  .copyWith(letterSpacing: 1, height: 1.29),
            ),
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Container(
              margin: EdgeInsets.only(bottom: 20.h),
              child: Text(
                course.institute,
                style: TextStyleHelper.instance.body14MediumPlusJakartaSans
                    .copyWith(height: 1.29),
              ),
            ),
          ),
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
                    '${(course.enrolledStudents / 1000).toStringAsFixed(1)}k students already enrolled',
                    style: TextStyleHelper.instance.label7MediumPlusJakartaSans
                        .copyWith(height: 1.43),
                  ),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Container(
              margin: EdgeInsets.only(right: 6.h),
              child: Text(
                '${course.price}\$',
                style: TextStyleHelper.instance.title21BoldPlusJakartaSans
                    .copyWith(letterSpacing: 1, height: 1.29),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // COURSE DETAILS TITLE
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

  // DESCRIPTION
  Widget _buildDescriptionSection(BuildContext context, CourseDetail course) {
    return Container(
      margin: EdgeInsets.only(top: 8.h, left: 20.h),
      child: Row(
        children: [
          Expanded(
            child: ReadMoreText(
              course.description,
              trimLines: 3,
              colorClickableText: appTheme.teal_700,
              trimMode: TrimMode.Line,
              trimCollapsedText: '... Read More',
              trimExpandedText: ' Read Less',
              style: TextStyleHelper.instance.label11RegularPlusJakartaSans
                  .copyWith(height: 1.18),
            ),
          ),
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

  // COURSE FEATURES
  Widget _buildCourseFeaturesList(BuildContext context, CourseDetail course) {
    return Container(
      margin: EdgeInsets.only(top: 24.h, left: 36.h, right: 36.h),
      child: Column(
        spacing: 12.h,
        children: [
          _buildFeatureRow(
            ImageConstant.imgBookFill,
            'Lectures',
            '${course.lectures}+ Lectures',
          ),
          _buildFeatureRow(
            ImageConstant.imgTimeFill,
            'Learning Time',
            course.duration,
          ),
          _buildFeatureRow(
            ImageConstant.imgAwardFill,
            'Certification',
            course.certification,
          ),
        ],
      ),
    );
  }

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

  // SKILLS SECTION
  Widget _buildSkillsSection(BuildContext context, CourseDetail course) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.only(top: 22.h, left: 20.h),
          child: Text(
            'Skills',
            style: TextStyleHelper.instance.title18BoldPlusJakartaSans
                .copyWith(color: appTheme.teal_700, height: 1.28),
          ),
        ),
        if (course.skills.isNotEmpty)
          Container(
            margin: EdgeInsets.only(top: 10.h, left: 20.h, right: 30.h),
            child: Wrap(
              spacing: 10.h,
              runSpacing: 10.h,
              children: course.skills
                  .map<Widget>((skill) => _buildSkillChip(skill))
                  .toList(),
            ),
          ),
      ],
    );
  }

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

  // ENROLL BUTTON
  Widget _buildEnrollButton(
      BuildContext context, CourseDetailController controller) {
    return Container(
      margin: EdgeInsets.only(top: 34.h, left: 36.h),
      child: CustomButton(
        text: 'Enroll Now',
        onPressed: () => controller.enrollNow(),
        width: 320.h,
        height: 50.h,
        backgroundColor: appTheme.teal_700,
        textColor: appTheme.teal_50,
        borderRadius: 5.h,
        padding: EdgeInsets.all(15.h),
        fontSize: 16.fSize,
        fontWeight: FontWeight.w600,
        isUppercase: true,
      ),
    );
  }

  // TRIAL TEXT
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
