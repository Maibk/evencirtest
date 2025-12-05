import 'package:evencirtest/controller/nutrition_controller.dart';
import 'package:evencirtest/model/workout_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PlanController extends GetxController {
  final NutritionController _nutritionController = Get.find<NutritionController>();

  var workoutSchedule = <DateTime, List<Workout>>{}.obs;

  @override
  void onInit() {
    super.onInit();
    var start = _nutritionController.currentWeekStart.value;

    var day1 = start.add(const Duration(days: 0));
    var day2 = start.add(const Duration(days: 3));

    workoutSchedule.clear();

    workoutSchedule[DateTime(day1.year, day1.month, day1.day)] = [
      Workout(
        id: '1',
        type: 'Arms Workout',
        name: 'Arm Blaster',
        duration: '25m - 30m',
        categoryColor: const Color(0xFF4CAF50),
        icon: Icons.fitness_center,
      ),
    ];

    workoutSchedule[DateTime(day2.year, day2.month, day2.day)] = [
      Workout(
        id: '2',
        type: 'Leg Workout',
        name: 'Leg Day Blitz',
        duration: '25m - 30m',
        categoryColor: const Color(0xFF7C4DFF),
        icon: Icons.directions_run,
      ),
    ];
  }

  int get currentWeek => _nutritionController.currentWeek.value;
  int get totalWeeks => _nutritionController.totalWeeks;

  List<DateTime> getWeekDates() {
    var start = _nutritionController.currentWeekStart.value;
    return List.generate(7, (index) => start.add(Duration(days: index)));
  }

  String getTotalDuration() {
    int totalMinutes = 0;
    List<DateTime> weekDates = getWeekDates();

    for (var date in weekDates) {
      if (workoutSchedule.containsKey(date)) {
        for (var _ in workoutSchedule[date]!) {
          totalMinutes += 30;
        }
      }
    }

    return '${totalMinutes}min';
  }

  void moveWorkout(DateTime fromDate, DateTime toDate, Workout workout) {
    if (workoutSchedule.containsKey(fromDate)) {
      var workouts = workoutSchedule[fromDate]!;
      workouts.removeWhere((w) => w.id == workout.id);
      if (workouts.isEmpty) {
        workoutSchedule.remove(fromDate);
      } else {
        workoutSchedule[fromDate] = workouts;
      }
    }

    if (!workoutSchedule.containsKey(toDate)) {
      workoutSchedule[toDate] = [];
    }
    workoutSchedule[toDate]!.add(workout);

    workoutSchedule.refresh();
  }
}
