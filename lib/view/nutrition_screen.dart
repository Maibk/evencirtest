import 'package:evencirtest/controller/nutrition_controller.dart';
import 'package:evencirtest/utils/app_assets.dart';
import 'package:evencirtest/utils/app_colors.dart';
import 'package:evencirtest/widgets/calendar_bottom_sheet.dart';
import 'package:evencirtest/widgets/hydration_card.dart';
import 'package:evencirtest/widgets/insight_card.dart';
import 'package:evencirtest/widgets/workout_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class NutritionScreen extends StatelessWidget {
  NutritionScreen({super.key});
  final NutritionController controller = Get.put(NutritionController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        primary: true,
        surfaceTintColor: Colors.black,
        backgroundColor: Colors.black,
        elevation: 0,
        leading: SvgPicture.asset(AppAssets.notificationBell, fit: BoxFit.scaleDown),
        title: Obx(
          () => GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              showModalBottomSheet(
                context: context,
                backgroundColor: Colors.transparent,
                isScrollControlled: true,
                builder: (context) => CalendarBottomSheet(
                  initialDate: controller.selectedDate.value,
                  onDateSelected: (date) {
                    controller.updateSelectedDate(date);
                  },
                ),
              );
            },
            child: Row(
              spacing: 4,
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(AppAssets.weekIcon, fit: BoxFit.scaleDown),
                Text(
                  'Week ${controller.currentWeek}/${controller.totalWeeks}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.normal, color: Colors.white),
                ),
                const Icon(Icons.arrow_drop_down, color: Colors.white),
              ],
            ),
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              Obx(
                () => Text(
                  controller.isToday ? 'Today, ${controller.formattedDate}' : controller.formattedDayWithDate,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 80, // Reduced height to match compact design
                child: Obx(() {
                  List<DateTime> weekDates = controller.getWeekDates();
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: weekDates.map((date) {
                      bool isSelected =
                          date.year == controller.selectedDate.value.year &&
                          date.month == controller.selectedDate.value.month &&
                          date.day == controller.selectedDate.value.day;

                      return GestureDetector(
                        onTap: () => controller.updateSelectedDate(date),
                        child: Column(
                          children: [
                            Text(
                              DateFormat('E').format(date).substring(0, 1).toUpperCase() +
                                  (DateFormat('E').format(date).length > 1 ? DateFormat('E').format(date).substring(1, 2).toUpperCase() : ""),
                              style: TextStyle(color: AppColors.white, fontSize: 12, fontWeight: FontWeight.w500),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: isSelected ? AppColors.secondaryColor : Colors.transparent,
                                shape: BoxShape.circle,
                                border: isSelected ? Border.all(color: const Color(0xFF00C896), width: 1.5) : null,
                              ),
                              child: Center(
                                child: Container(
                                  width: 32,
                                  height: 32,
                                  decoration: BoxDecoration(
                                    color: isSelected ? Colors.transparent : AppColors.secondaryColor,
                                    shape: BoxShape.circle,
                                    border: isSelected ? Border.all(color: Colors.transparent) : null,
                                  ),
                                  child: Center(
                                    child: Text(date.day.toString(), style: const TextStyle(color: Colors.white, fontSize: 14)),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            // Dot below
                            if (isSelected)
                              Container(
                                width: 7,
                                height: 7,
                                decoration: const BoxDecoration(color: Color(0xFF00C896), shape: BoxShape.circle),
                              )
                            else
                              const SizedBox(height: 4),
                          ],
                        ),
                      );
                    }).toList(),
                  );
                }),
              ),

              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(color: Colors.grey[800], borderRadius: BorderRadius.circular(2)),
                ),
              ),

              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Workouts',
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w400),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Obx(() => SvgPicture.asset(controller.isNightTime.value ? AppAssets.nightIcon : AppAssets.dayIcon)),
                      const SizedBox(width: 8),
                      const Text('9°', style: TextStyle(color: Colors.white, fontSize: 24)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const WorkoutCard(),
              const SizedBox(height: 32),
              const Text(
                'My Insights',
                style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w400),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: InsightCard(
                      title: '',
                      value: '550',
                      subtitle: 'Calories',
                      bottomText: '1950 Remaining',
                      progress: 0.22, // 550/2500 approx
                      progressColor: const Color(0xFF00C896), // Teal
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: InsightCard(title: '', value: '75', subtitle: 'kg', bottomText: 'Weight', changeText: '+1.6kg', isPositiveChange: true),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const HydrationCard(),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
