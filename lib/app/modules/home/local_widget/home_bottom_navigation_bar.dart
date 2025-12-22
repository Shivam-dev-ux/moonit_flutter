import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:line_icons/line_icons.dart';
import 'package:moonit/app/theams/app_colors.dart';

class HomeBottomNavigationBar extends StatelessWidget {
  final int selectedIndex;
  final Function onTabChange;

  const HomeBottomNavigationBar({
    super.key,
    required this.selectedIndex,
    required this.onTabChange
  });

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16).copyWith(top: 0),
      child: Container(
        decoration: BoxDecoration(
          color: whiteColor,
          border: Border.all(color: bottomUnselectIconColor, width: 0.5),
          borderRadius: BorderRadius.circular(100),
          boxShadow: [
            BoxShadow(
              blurRadius: 20,
              color: Colors.black.withValues(alpha: .1),
            )
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8),
            child: GNav(
              rippleColor: Colors.grey[300]!,
              hoverColor: Colors.grey[100]!,
              gap: 8,
              activeColor: whiteColor,
              iconSize: 24,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12).copyWith(left: 10),
              duration: Duration(milliseconds: 400),
              tabBackgroundColor: bottomBarTabsColor,
              color: bottomUnselectIconColor,
              tabs: [
                GButton(
                    icon: (selectedIndex == 0) ? Icons.home : Icons.home_outlined,
                    text: "homePage/bottomTabBar/home".tr
                ),
                GButton(
                  icon: LineIcons.search,
                  text: "homePage/bottomTabBar/search".tr
                ),
                GButton(
                  icon: LineIcons.shoppingBasket,
                  text: "homePage/bottomTabBar/cart".tr
                ),
                GButton(
                  icon: LineIcons.user,
                  text: "homePage/bottomTabBar/user".tr
                ),
              ],
              selectedIndex: selectedIndex,
              onTabChange: (index) => onTabChange(index),
            ),
          ),
        ),
      ),
    );
  }
}