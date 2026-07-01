
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:lvs_innovation/Screen/Dashboard/DashboardController.dart';
import 'package:lvs_innovation/Resources/Widgets/AppGap.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DashboardController>(
      init: DashboardController(),
      builder: (c) {
        return Scaffold(
          backgroundColor: Colors.white,
          extendBody: true,
          body: SafeArea(
            bottom: false,
            child: IndexedStack(
              index: c.selectedBottomBarIndex,
              children: [
                _buildPlaceholderTab("Home Feed Screen", Icons.home_outlined, c),
                _buildPlaceholderTab("Party Room Screen", Icons.celebration, c),
                _buildHomeTab(context, c),
                _buildPlaceholderTab("Chats Inbox Screen", Icons.chat_bubble_outline, c),
                _buildPlaceholderTab("Profile Screen", Icons.person_outline_outlined, c),
              ],
            ),
          ),
          bottomNavigationBar: Stack(
            clipBehavior: Clip.none,
            children: [
              CurvedNavigationBar(
                index: c.selectedBottomBarIndex,
                height: 8.h.clamp(0.0, 75.0),
                backgroundColor: Colors.transparent,
                color: const Color(0xFF76C043),
                buttonBackgroundColor: Colors.white,
                animationDuration: const Duration(milliseconds: 300),
                animationCurve: Curves.easeInOut,
                items: <Widget>[
                  Icon(
                    Icons.home_outlined,
                    size: c.selectedBottomBarIndex == 0 ? 4.h : 3.2.h,
                    color: c.selectedBottomBarIndex == 0 ? const Color(0xFF76C043) : Colors.white,
                  ),
                  Icon(
                    Icons.celebration_outlined,
                    size: c.selectedBottomBarIndex == 1 ? 4.h : 3.2.h,
                    color: c.selectedBottomBarIndex == 1 ? const Color(0xFF76C043) : Colors.white,
                  ),
                  Icon(
                    Icons.sensors,
                    size: c.selectedBottomBarIndex == 2 ? 4.h : 3.2.h,
                    color: c.selectedBottomBarIndex == 2 ? const Color(0xFF76C043) : Colors.white,
                  ),
                  Icon(
                    Icons.chat_bubble_outline,
                    size: c.selectedBottomBarIndex == 3 ? 4.h : 3.2.h,
                    color: c.selectedBottomBarIndex == 3 ? const Color(0xFF76C043) : Colors.white,
                  ),
                  Icon(
                    Icons.person_outline,
                    size: c.selectedBottomBarIndex == 4 ? 4.h : 3.2.h,
                    color: c.selectedBottomBarIndex == 4 ? const Color(0xFF76C043) : Colors.white,
                  ),
                ],
                onTap: (index) {
                  c.setBottomBarIndex(index);
                },
              ),

              // Stationary labels overlay at the bottom matching user design
              Positioned(
                bottom: 0.7.h.clamp(0.0, 7.0),
                left: 0,
                right: 0,
                child: IgnorePointer(
                  child: Row(
                    children: [
                      Expanded(child: Center(child: _buildStaticLabel("Home", c.selectedBottomBarIndex == 0))),
                      Expanded(child: Center(child: _buildStaticLabel("Party", c.selectedBottomBarIndex == 1))),
                      Expanded(child: Center(child: _buildStaticLabel("Go Live", c.selectedBottomBarIndex == 2))),
                      Expanded(child: Center(child: _buildStaticLabel("Chats", c.selectedBottomBarIndex == 3))),
                      Expanded(child: Center(child: _buildStaticLabel("Profile", c.selectedBottomBarIndex == 4))),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Build static text labels positioned under active icons
  Widget _buildStaticLabel(String label, bool isActive) {
    return Text(
      label,
      style: TextStyle(
        color: Colors.white,
        fontSize: 12.sp,
        fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
      ),
    );
  }

  // HOME TAB WIDGETS
  Widget _buildHomeTab(BuildContext context, DashboardController c) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Top App Bar Area
        Container(
          width: double.infinity,
          color: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.5.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Logo
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 5,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Image.asset(
                  "assets/images/logo.png",
                  height: 5.5.h,
                  fit: BoxFit.contain,
                ),
              ),

              // Right action items
              Row(
                children: [
                  // Notification bell
                  Stack(
                    children: [
                      Container(
                        padding: EdgeInsets.all(2.5.w),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE5E7EB),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.06),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.notifications_none_outlined,
                          size: 3.h,
                          color: const Color(0xFF1E232C),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Container(
                          padding: EdgeInsets.all(1.w),
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          constraints: BoxConstraints(
                            minWidth: 4.5.w,
                            minHeight: 4.5.w,
                          ),
                          child: Text(
                            "3",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ],
                  ),

                  AppGap.h(3.w),

                  // Green wallet bag button
                  Container(
                    padding: EdgeInsets.all(2.5.w),
                    decoration: BoxDecoration(
                      color: const Color(0xFF00B02A),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF00B02A).withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.shopping_bag_outlined,
                      size: 3.h,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Categories selector
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          child: Row(
            children: [
              _buildCategoryItem("Stream", c),
              AppGap.h(6.w),
              _buildCategoryItem("Hot", c),
              AppGap.h(6.w),
              _buildCategoryItem("Follow", c),
            ],
          ),
        ),

        AppGap.v(1.5.h),

        // Filters list
        SizedBox(
          height: 4.2.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 5.w),
            itemCount: c.filters.length,
            itemBuilder: (context, index) {
              final filter = c.filters[index];
              final isSelected = c.activeFilter == filter["name"];
              return Container(
                margin: EdgeInsets.only(right: 2.w),
                child: ChoiceChip(
                  label: Row(
                    children: [
                      Text(
                        filter["flag"]!,
                        style: TextStyle(fontSize: 14.sp),
                      ),
                      AppGap.h(1.5.w),
                      Text(
                        filter["name"]!,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          color: isSelected ? Colors.black : const Color(0xFF6A707C),
                        ),
                      ),
                    ],
                  ),
                  selected: isSelected,
                  onSelected: (selected) {
                    if (selected) {
                      c.changeFilter(filter["name"]!);
                    }
                  },
                  padding: EdgeInsets.symmetric(horizontal: 1.w, vertical: 0.5.h),
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
                  selectedColor: const Color(0xFFE8F5E9),
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(
                      color: isSelected ? const Color(0xFF00B02A) : const Color(0xFFE0E0E0),
                      width: isSelected ? 1.2 : 0.8,
                    ),
                  ),
                  showCheckmark: false,
                  elevation: 0,
                  pressElevation: 0,
                ),
              );
            },
          ),
        ),

        AppGap.v(2.h),

        // Main Live Streams Grid
        Expanded(
          child: GridView.builder(
            padding: EdgeInsets.only(left: 5.w, right: 5.w, bottom: 10.h),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 4.w,
              mainAxisSpacing: 4.w,
              childAspectRatio: 0.75,
            ),
            itemCount: c.streams.length,
            itemBuilder: (context, index) {
              final stream = c.streams[index];
              return _buildStreamCard(context, stream);
            },
          ),
        ),
      ],
    );
  }

  // category selector items
  Widget _buildCategoryItem(String title, DashboardController c) {
    final isActive = c.activeCategory == title;
    return InkWell(
      onTap: () => c.changeCategory(title),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 17.sp,
          fontWeight: isActive ? FontWeight.bold : FontWeight.w400,
          color: isActive ? const Color(0xFF00B02A) : const Color(0xFF9EA3AE),
        ),
      ),
    );
  }

  // dynamic streamer card
  Widget _buildStreamCard(BuildContext context, StreamModel stream) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            // Thumbnail Image background
            Positioned.fill(
              child: Image.asset(
                stream.image,
                fit: BoxFit.cover,
              ),
            ),

            // Bottom gradient overlay to make text highly readable
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.75),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),

            // Viewer count tag on top left
            Positioned(
              left: 3.w,
              top: 1.h,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 2.5.w, vertical: 0.5.h),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.remove_red_eye,
                      color: Colors.white,
                      size: 1.6.h,
                    ),
                    AppGap.h(1.w),
                    Text(
                      stream.views,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Streamer profile meta and follow button at bottom
            Positioned(
              left: 2.w,
              right: 2.w,
              bottom: 1.h,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Profile picture placeholder, flag and name
                  Expanded(
                    child: Row(
                      children: [
                        Container(
                          width: 6.5.w,
                          height: 6.5.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white54, width: 1),
                            color: Colors.transparent,
                          ),
                        ),

                        AppGap.h(1.5.w),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                stream.name,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13.sp,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                stream.flag,
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 10.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Yellow "+ Follow" button
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 2.5.w, vertical: 0.6.h),
                    decoration: BoxDecoration(
                      color: const Color(0xFFCBE800), // Lime yellow
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Text(
                      "+ Follow",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 11.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // GENERAL PLACEHOLDER TAB WIDGETS
  Widget _buildPlaceholderTab(String title, IconData icon, DashboardController c) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(10.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 10.h,
              color: const Color(0xFF00B02A),
            ),
            AppGap.v(2.h),
            Text(
              title,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E232C),
              ),
              textAlign: TextAlign.center,
            ),
            AppGap.v(1.h),
            Text(
              "We are preparing this screen for you. Check back soon!",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12.sp,
                color: const Color(0xFF6A707C),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
