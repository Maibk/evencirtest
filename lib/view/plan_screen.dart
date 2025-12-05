import 'package:evencirtest/controller/plan_controller.dart';
import 'package:evencirtest/model/workout_model.dart';
import 'package:evencirtest/utils/app_assets.dart';
import 'package:evencirtest/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class TrainingCalendar extends StatelessWidget {
  TrainingCalendar({super.key});
  final controller = Get.put(PlanController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Training Calendar',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Save',
                      style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),

            Obx(() {
              final weekDates = controller.getWeekDates();
              return Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF151515),

                  border: Border(top: BorderSide(color: const Color(0xFF4855DF), width: 2)),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Week ${controller.currentWeek}/${controller.totalWeeks}',
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.normal, color: Colors.white),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${DateFormat('MMMM d').format(weekDates.first)}-${DateFormat('d').format(weekDates.last)}',
                          style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                        ),
                      ],
                    ),
                    Text('Total: ${controller.getTotalDuration()}', style: TextStyle(fontSize: 14, color: Colors.grey[500])),
                  ],
                ),
              );
            }),

            // Timeline List
            Expanded(
              child: Obx(() {
                final weekDates = controller.getWeekDates();
                // trigger rebuild on schedule change
                // ignore: unused_local_variable
                var _ = controller.workoutSchedule.length;

                return ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: weekDates.length + 1,
                  itemBuilder: (context, index) {
                    if (index == weekDates.length) {
                      return _buildNextWeekPreview(controller);
                    }
                    return _buildDayRow(context, controller, weekDates[index]);
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDayRow(BuildContext context, PlanController controller, DateTime date) {
    bool hasWorkout = controller.workoutSchedule.containsKey(date) && controller.workoutSchedule[date]!.isNotEmpty;
    bool isToday = date.day == DateTime.now().day && date.month == DateTime.now().month; // simplified check

    return DragTarget<Map<String, dynamic>>(
      onWillAccept: (data) => true,
      onAccept: (data) {
        DateTime fromDate = data['date'] as DateTime;
        Workout workout = data['workout'] as Workout;
        if (fromDate != date) {
          controller.moveWorkout(fromDate, date, workout);
        }
      },
      builder: (context, candidateData, rejectedData) {
        return Container(
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: Colors.grey[900]!, width: 0.5)),
          ),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Date Column
                Container(
                  width: 70,
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Column(
                    children: [
                      Text(
                        DateFormat('E').format(date),
                        style: TextStyle(fontSize: 14, color: isToday ? Colors.white : Colors.grey[500], fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${date.day}',
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w400, color: Colors.white),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 12.0),
                    child: hasWorkout
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: controller.workoutSchedule[date]!.map((workout) => _buildWorkoutCard(date, workout)).toList(),
                          )
                        : Container(height: 50),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildWorkoutCard(DateTime date, Workout workout) {
    return LongPressDraggable<Map<String, dynamic>>(
      data: {'date': date, 'workout': workout},
      feedback: Material(color: Colors.transparent, child: _buildCardContent(workout, isDragging: true)),
      childWhenDragging: Opacity(opacity: 0.3, child: _buildCardContent(workout)),
      child: _buildCardContent(workout),
    );
  }

  Widget _buildCardContent(Workout workout, {bool isDragging = false}) {
    Color pillColor = workout.categoryColor;
    Color chipBg = pillColor.withOpacity(0.2);

    return Container(
      width: isDragging ? 300 : double.infinity,
      height: 72,
      margin: const EdgeInsets.only(bottom: 0),
      decoration: BoxDecoration(
        border: Border(left: BorderSide(color: AppColors.white, width: 8)),

        color: const Color(0xFF1C1C1E),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(padding: const EdgeInsets.only(right: 12.0, left: 12, bottom: 20), child: SvgPicture.asset(AppAssets.dotsIcon)),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Tag
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(color: chipBg, borderRadius: BorderRadius.circular(4)),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(workout.icon, size: 10, color: pillColor),
                      const SizedBox(width: 4),
                      Text(
                        workout.type,
                        style: TextStyle(color: pillColor, fontSize: 10, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                // Title
                Text(
                  workout.name,
                  style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),

          // Duration
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Text(workout.duration, style: TextStyle(color: AppColors.white, fontSize: 12)),
          ),
        ],
      ),
    );
  }

  Widget _dot() {
    return Container(); // Handled by Wrap above
  }

  Widget _buildNextWeekPreview(PlanController controller) {
    return Container(
      color: Colors.black, // Background for separation
      child: Column(
        children: [
          // Bottom border of last item is handled by list item
          // Divider for Week 3
          Container(height: 1, color: const Color(0xFF00C896), margin: const EdgeInsets.only(top: 0)),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Week 2',
                      style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text('December 14-22', style: TextStyle(color: Colors.grey[500], fontSize: 14)),
                  ],
                ),
                Text('Total: 60min', style: TextStyle(color: Colors.grey[500], fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
