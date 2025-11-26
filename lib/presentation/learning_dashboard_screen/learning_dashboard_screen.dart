import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_search_view.dart';
import '../../controllers/dashboard_controller.dart';
import './widgets/course_card_widget.dart';
import './widgets/suggestion_card_widget.dart';

class LearningDashboardScreen extends StatelessWidget {
  final TextEditingController searchController = TextEditingController();

  LearningDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Obținem controller-ul cu GetX
    final DashboardController controller = Get.find<DashboardController>();

    return Scaffold(
      backgroundColor: appTheme.white_A700,

      // AppBar normal (fără Obx direct aici)
      appBar: _buildAppBar(controller),

      // Body cu Obx pentru reactivitate
      body: Obx(() {
        // Afișăm loading indicator dacă datele se încarcă
        if (controller.isLoading.value) {
          return Center(
            child: CircularProgressIndicator(
              color: appTheme.teal_700,
            ),
          );
        }

        // Afișăm conținutul când datele sunt încărcate
        return RefreshIndicator(
          onRefresh: controller.refreshData,
          color: appTheme.teal_700,
          child: SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            child: Padding(
              padding: EdgeInsets.only(top: 4.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomSearchView(
                    controller: searchController,
                    placeholder: "Search ",
                    margin: EdgeInsets.symmetric(horizontal: 20.h),
                    searchIconPath: ImageConstant.imgSearch,
                  ),
                  _buildContinueWatchingSection(context, controller),
                  _buildCategoriesSection(context, controller),
                  _buildSuggestionsSection(context, controller),
                  _buildTopCoursesSection(context, controller),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  // AppBar care se reconstruiește automat când se schimbă user-ul
  PreferredSizeWidget _buildAppBar(DashboardController controller) {
    return PreferredSize(
      preferredSize: Size.fromHeight(kToolbarHeight),
      child: Obx(() => CustomAppBar(
        title: "Welcome ",
        userName: controller.user.value?.name ?? "User",
        trailingIcon: ImageConstant.imgNotification2Fill,
        onTrailingPressed: () => _onNotificationTapped(),
      )),
    );
  }

  // CONTINUE WATCHING SECTION
  Widget _buildContinueWatchingSection(
      BuildContext context, DashboardController controller) {
    return Container(
      margin: EdgeInsets.only(top: 16.h, left: 20.h, right: 28.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Continue Watching",
            style: TextStyleHelper.instance.title18BoldPlusJakartaSans,
          ),
          SizedBox(height: 10.h),
          Container(
            margin: EdgeInsets.only(left: 8.h),
            child: Obx(() => Column(
              spacing: 10.h,
              children: controller.continueWatchingCourses
                  .map((course) => CourseCardWidget(
                image: course.image,
                title: course.title,
                institution: course.institute,
                rating: course.rating.toString(),
                progress: (course.progress ?? 0) / 100,
                progressText: '${course.progress ?? 0}% Completed',
                onTap: () => _onCourseCardTapped(course.title),
              ))
                  .toList(),
            )),
          ),
        ],
      ),
    );
  }

  // CATEGORIES SECTION
  Widget _buildCategoriesSection(
      BuildContext context, DashboardController controller) {
    return Container(
      margin: EdgeInsets.only(top: 16.h, left: 20.h, right: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Categories",
                style: TextStyleHelper.instance.title18BoldPlusJakartaSans,
              ),
              Text(
                "See All",
                style: TextStyleHelper.instance.label10RegularPlusJakartaSans
                    .copyWith(decoration: TextDecoration.underline),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Obx(() => Row(
            spacing: 8.h,
            mainAxisAlignment: MainAxisAlignment.center,
            children: controller.categories
                .take(3)
                .map((category) => Container(
              padding: EdgeInsets.symmetric(
                  horizontal: 8.h, vertical: 6.h),
              decoration: BoxDecoration(
                border:
                Border.all(color: appTheme.teal_700, width: 0),
                borderRadius: BorderRadius.circular(16.h),
              ),
              child: Text(
                category.name,
                style: TextStyleHelper
                    .instance.label11SemiBoldPlusJakartaSans,
              ),
            ))
                .toList(),
          )),
        ],
      ),
    );
  }

  // SUGGESTIONS SECTION
  Widget _buildSuggestionsSection(
      BuildContext context, DashboardController controller) {
    return Container(
      margin: EdgeInsets.only(top: 16.h, left: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Suggestions for You",
                style: TextStyleHelper.instance.title18BoldPlusJakartaSans,
              ),
              Container(
                margin: EdgeInsets.only(right: 20.h),
                child: Text(
                  "See All",
                  style: TextStyleHelper.instance.label10RegularPlusJakartaSans
                      .copyWith(decoration: TextDecoration.underline),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Obx(() => SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: 14.h,
              children: controller.suggestions
                  .map((suggestion) => SuggestionCardWidget(
                image: suggestion.image,
                title: suggestion.title,
                institution: suggestion.institute,
                rating: suggestion.rating.toString(),
                bookmarkIcon: ImageConstant.imgVector,
                onTap: () => _onSuggestionCardTapped(suggestion.title),
                onBookmarkTap: () => _onBookmarkTapped(),
              ))
                  .toList(),
            ),
          )),
        ],
      ),
    );
  }

  // TOP COURSES SECTION
  Widget _buildTopCoursesSection(
      BuildContext context, DashboardController controller) {
    return Container(
      margin: EdgeInsets.only(top: 16.h, bottom: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Top Courses",
                  style: TextStyleHelper.instance.title18BoldPlusJakartaSans,
                ),
                Text(
                  "See All",
                  style: TextStyleHelper.instance.label10RegularPlusJakartaSans
                      .copyWith(decoration: TextDecoration.underline),
                ),
              ],
            ),
          ),
          SizedBox(height: 10.h),
          Obx(() => SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: 14.h,
              children: controller.topCourses
                  .map((course) => SuggestionCardWidget(
                image: course.image,
                title: course.title,
                institution: course.institute,
                rating: course.rating.toString(),
                bookmarkIcon: ImageConstant.imgVectorTeal90014x10,
                onTap: () => _onTopCourseCardTapped(course.title),
                onBookmarkTap: () => _onBookmarkTapped(),
              ))
                  .toList(),
            ),
          )),
        ],
      ),
    );
  }

  // TAP HANDLERS
  void _onNotificationTapped() {
    Get.snackbar(
      'Notifications',
      'You have 3 new notifications',
      snackPosition: SnackPosition.TOP,
      duration: Duration(seconds: 2),
    );
  }

  void _onCourseCardTapped(String title) {
    if (title == 'Typography and Layout Design') {
      Get.toNamed(AppRoutes.courseDetailScreen);
    }
  }

  void _onSuggestionCardTapped(String title) {
    if (title == 'Typography and Layout Design') {
      Get.toNamed(AppRoutes.courseDetailScreen);
    }
  }

  void _onTopCourseCardTapped(String title) {
    // Nu deschide nimic
  }

  void _onBookmarkTapped() {

  }
}