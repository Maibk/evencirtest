import 'package:evencirtest/controller/navigation_controller.dart';
import 'package:evencirtest/utils/app_assets.dart';
import 'package:evencirtest/view/mood_screen.dart';
import 'package:evencirtest/view/nutrition_screen.dart';
import 'package:evencirtest/view/plan_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class MainWrapper extends StatelessWidget {
  MainWrapper({super.key});

  final NavigationController controller = Get.put(NavigationController());
  final List<Widget> screens = [NutritionScreen(), TrainingCalendar(), MoodScreen(), const SizedBox()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => IndexedStack(index: controller.currentIndex.value, children: screens)),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: Colors.grey[900]!, width: 1)),
        ),
        child: Theme(
          data: ThemeData(splashColor: Colors.transparent, highlightColor: Colors.transparent),
          child: Obx(
            () => BottomNavigationBar(
              currentIndex: controller.currentIndex.value,
              onTap: (index) {
                controller.changePage(index);
              },
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.black,
              selectedItemColor: Colors.white,
              unselectedItemColor: Colors.grey[700],
              selectedFontSize: 11,
              unselectedFontSize: 11,
              iconSize: 28,
              items: [
                BottomNavigationBarItem(
                  icon: SvgPicture.asset(AppAssets.nutritionIcon, colorFilter: ColorFilter.mode(Colors.grey[700]!, BlendMode.srcIn)),
                  activeIcon: SvgPicture.asset(AppAssets.nutritionIcon, colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn)),
                  label: 'Nutrition',
                ),
                BottomNavigationBarItem(
                  icon: SvgPicture.asset(AppAssets.planIcon, colorFilter: ColorFilter.mode(Colors.grey[700]!, BlendMode.srcIn)),
                  activeIcon: SvgPicture.asset(AppAssets.planIcon, colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn)),
                  label: 'Plan',
                ),
                BottomNavigationBarItem(
                  icon: SvgPicture.asset(AppAssets.moodIcon, colorFilter: ColorFilter.mode(Colors.grey[700]!, BlendMode.srcIn)),
                  activeIcon: SvgPicture.asset(AppAssets.moodIcon, colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn)),
                  label: 'Mood',
                ),
                BottomNavigationBarItem(
                  icon: SvgPicture.asset(AppAssets.profileIcon, colorFilter: ColorFilter.mode(Colors.grey[700]!, BlendMode.srcIn)),
                  activeIcon: SvgPicture.asset(AppAssets.profileIcon, colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn)),
                  label: 'Profile',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
