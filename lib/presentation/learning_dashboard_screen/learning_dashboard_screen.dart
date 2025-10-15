import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_search_view.dart';
import './widgets/course_card_widget.dart';
import './widgets/suggestion_card_widget.dart';

class LearningDashboardScreen extends StatelessWidget {
  // controller pentru search
  final TextEditingController searchController = TextEditingController();

  LearningDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.white_A700,

      // bara de sus
      appBar: CustomAppBar(
        title: "Welcome ",
        userName: "Sidra",
        trailingIcon: ImageConstant.imgNotification2Fill,
        onTrailingPressed: () => _onNotificationTapped(context),
      ),

      // continutul principal
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(top: 4.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // search bar
              CustomSearchView(
                controller: searchController,
                placeholder: "Search ",
                margin: EdgeInsets.symmetric(horizontal: 20.h),
                searchIconPath: ImageConstant.imgSearch,
              ),

              // sectiuni
              _buildContinueWatchingSection(context),
              _buildCategoriesSection(context),
              _buildSuggestionsSection(context),
              _buildTopCoursesSection(context),
            ],
          ),
        ),
      ),
    );
  }

  // SECTIUNEA CONTINUE WATCHING----------------------------------------------------------------
  Widget _buildContinueWatchingSection(BuildContext context) {
    List<Map<String, dynamic>> continueWatchingData = [
      {
        'image': ImageConstant.imgRectangle12,
        'title': 'UI/UX Design Essentials',
        'institution': 'Tech Innovations University',
        'rating': '4.9',
        'progress': 0.79,
        'progressText': '79% Completed',
      },
      {
        'image': ImageConstant.imgImage9,
        'title': 'Graphic Design Fundamentals',
        'institution': 'Criative Arts Institute',
        'rating': '4.7',
        'progress': 0.35,
        'progressText': '35% Completed',
      },
    ];
//----------------------------------------------------------------------------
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
            child: Column(
              spacing: 10.h,
              children: continueWatchingData
                  .map((course) => CourseCardWidget(
                image: course['image'],
                title: course['title'],
                institution: course['institution'],
                rating: course['rating'],
                progress: course['progress'],
                progressText: course['progressText'],
                // AICI filtram: doar Typography deschide pagina
                onTap: () => _onCourseCardTapped(
                  context,
                  course['title'],
                ),
              ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  // SECTIUNEA CATEGORIES-------------------------------------------------------------------

  Widget _buildCategoriesSection(BuildContext context) {
    List<String> categories = [
      "Graphic Design",
      "User Interface",
      "User Experience"
    ];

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

          Row(
            spacing: 8.h,
            mainAxisAlignment: MainAxisAlignment.center,
            children: categories
                .map((category) => Container(
              padding: EdgeInsets.symmetric(
                  horizontal: 8.h, vertical: 6.h),
              decoration: BoxDecoration(
                border:
                Border.all(color: appTheme.teal_700, width: 0),
                borderRadius: BorderRadius.circular(16.h),
              ),
              child: Text(
                category,
                style: TextStyleHelper
                    .instance.label11SemiBoldPlusJakartaSans,
              ),
            ))
                .toList(),
          ),
        ],
      ),
    );
  }

  // SECTIUNEA SUGGESTIONS----------------------------------------------------------------------------

  Widget _buildSuggestionsSection(BuildContext context) {
    List<Map<String, dynamic>> suggestionsData = [
      {
        'image': ImageConstant.imgImage2,
        'title': 'Typography and Layout Design',
        'institution': 'Visual Communication College',
        'rating': '4.7',
        'bookmarkIcon': ImageConstant.imgVector,
      },
      {
        'image': ImageConstant.imgImage4,
        'title': 'Branding and Identity Design',
        'institution': 'Innovation and Design School',
        'rating': '4.4',
        'bookmarkIcon': ImageConstant.imgVectorTeal900,
      },
      {
        'image': ImageConstant.imgImage5,
        'title': 'Web Design Fundamentals',
        'institution': 'Web Development University',
        'rating': '4.9',
        'bookmarkIcon': ImageConstant.imgVector,
      },
    ];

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

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: 14.h,
              children: suggestionsData
                  .map((suggestion) => SuggestionCardWidget(
                image: suggestion['image'],
                title: suggestion['title'],
                institution: suggestion['institution'],
                rating: suggestion['rating'],
                bookmarkIcon: suggestion['bookmarkIcon'],
                // doar Typography deschide pagina
                onTap: () => _onSuggestionCardTapped(
                    context, suggestion['title']),
                onBookmarkTap: () => _onBookmarkTapped(context),
              ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  // ------------------------------
  // SECTIUNEA TOP COURSES
  // ------------------------------
  Widget _buildTopCoursesSection(BuildContext context) {
    List<Map<String, dynamic>> topCoursesData = [
      {
        'image': ImageConstant.imgImage6,
        'title': 'Animation and Motion Graphics',
        'institution': 'Animation Institute of Digital Arts',
        'rating': '4.7',
        'bookmarkIcon': ImageConstant.imgVectorTeal90014x10,
      },
      {
        'image': ImageConstant.imgImage7,
        'title': 'Game Design and Development',
        'institution': 'Game Development Academy',
        'rating': '4.4',
        'bookmarkIcon': ImageConstant.imgVectorTeal900,
      },
      {
        'image': ImageConstant.imgImage8,
        'title': 'Product Design and Innovation ',
        'institution': 'Product Design Institute',
        'rating': '4.9',
        'bookmarkIcon': ImageConstant.imgVectorTeal700,
      },
    ];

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

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: 14.h,
              children: topCoursesData
                  .map((course) => SuggestionCardWidget(
                image: course['image'],
                title: course['title'],
                institution: course['institution'],
                rating: course['rating'],
                bookmarkIcon: course['bookmarkIcon'],
                // nu deschidem pentru top courses
                onTap: () => _onTopCourseCardTapped(
                    context, course['title']),
                onBookmarkTap: () => _onBookmarkTapped(context),
              ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  // ------------------------------
  // FUNCTII PENTRU TAP
  // ------------------------------

  void _onNotificationTapped(BuildContext context) {
    // actiune cand apesi pe notificare
  }

  void _onCourseCardTapped(BuildContext context, String title) {
    if (title == 'Typography and Layout Design') {
      Navigator.of(context).pushNamed(AppRoutes.courseDetailScreen);
    }
  }

  void _onSuggestionCardTapped(BuildContext context, String title) {
    if (title == 'Typography and Layout Design') {
      Navigator.of(context).pushNamed(AppRoutes.courseDetailScreen);
    }
  }

  void _onTopCourseCardTapped(BuildContext context, String title) {
    // toate celelalte NU deschid nimic
  }

  void _onBookmarkTapped(BuildContext context) {
    // actiune cand apesi pe bookmark
  }
}
