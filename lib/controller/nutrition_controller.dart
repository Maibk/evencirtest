import 'dart:async';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class NutritionController extends GetxController {
  var selectedDate = DateTime.now().obs;
  var currentWeekStart = DateTime.now().obs;
  var currentWeek = 1.obs;
  var isNightTime = false.obs;
  final int totalWeeks = 4;
  late Timer _timer;

  @override
  void onInit() {
    super.onInit();
    updateWeekInfo(selectedDate.value);
    _updateTime();
    _timer = Timer.periodic(const Duration(minutes: 1), (timer) => _updateTime());
  }

  @override
  void onClose() {
    _timer.cancel();
    super.onClose();
  }

  void _updateTime() {
    var hour = DateTime.now().hour;
    isNightTime.value = hour < 6 || hour > 18;
  }

  void updateSelectedDate(DateTime date) {
    selectedDate.value = date;
    updateWeekInfo(date);
  }

  void updateWeekInfo(DateTime date) {
    currentWeekStart.value = _getWeekStart(date);
    currentWeek.value = _calculateWeekNumber(date);
  }

  DateTime _getWeekStart(DateTime date) {
    int daysToSubtract = date.weekday - 1;
    return DateTime(date.year, date.month, date.day).subtract(Duration(days: daysToSubtract));
  }

  int _calculateWeekNumber(DateTime date) {
    DateTime firstDayOfMonth = DateTime(date.year, date.month, 1);
    int daysDifference = date.difference(firstDayOfMonth).inDays;
    return (daysDifference / 7).floor() + 1;
  }

  List<DateTime> getWeekDates() {
    return List.generate(7, (index) => currentWeekStart.value.add(Duration(days: index)));
  }

  String get formattedDate => DateFormat('d MMM yyyy').format(selectedDate.value);
  String get formattedDayWithDate => DateFormat('EEEE, d MMM yyyy').format(selectedDate.value);
  bool get isToday =>
      selectedDate.value.year == DateTime.now().year &&
      selectedDate.value.month == DateTime.now().month &&
      selectedDate.value.day == DateTime.now().day;
}
