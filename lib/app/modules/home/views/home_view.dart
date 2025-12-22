import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:moonit/app/global_widget/app_bar/home_page_app_bar.dart';
import 'package:moonit/app/global_widget/mixins/common_operations.dart';
import 'package:moonit/app/modules/home/local_widget/home_bottom_navigation_bar.dart';
import 'package:moonit/app/modules/home/local_widget/home_page_view.dart';
import 'package:moonit/app/theams/app_colors.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> with CommonOperations {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      appBar: PreferredSize(
          preferredSize: Size.fromHeight(Get.height * 0.11),
          child: HomePageAppBar(
            dropDownItems: controller.dropDownItems,
            dropDownValue: controller.dropDownValue.value,
            onDropDownValueChange: controller.onDropDownValueChange,
          )),
      body: [
        HomePageView(),
        HomePageView(),
        HomePageView(),
        HomePageView(),
      ][controller.selectedIndex.value],
      bottomNavigationBar: HomeBottomNavigationBar(
        selectedIndex: controller.selectedIndex.value,
        onTabChange: controller.onBottomTabChanges
      ),
    ));
  }
}
