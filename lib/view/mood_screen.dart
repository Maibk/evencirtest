import 'package:evencirtest/controller/mood_controller.dart';
import 'package:evencirtest/widgets/slider_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class MoodScreen extends StatelessWidget {
  MoodScreen({super.key});
  final controller = Get.put(MoodController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(center: Alignment.topCenter, radius: .8, colors: [Color(0xFF2E335A), Colors.black], stops: [0.0, 0.7]),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                const Text(
                  'Mood',
                  style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                const SizedBox(height: 32),
                const Text(
                  'Start your day',
                  style: TextStyle(fontSize: 13, color: Color(0xFF8E8E93), fontWeight: FontWeight.w400),
                ),
                const SizedBox(height: 4),
                const Text(
                  'How are you feeling at the Moment?',
                  style: TextStyle(fontSize: 17, color: Colors.white, fontWeight: FontWeight.w400, height: 1.3),
                ),
                const Spacer(),
                Stack(
                  alignment: AlignmentGeometry.center,
                  children: [
                    Center(
                      child: CircularSlider(
                        onAngleChanged: (angle) {
                          controller.updateAngle(angle);
                        },
                      ),
                    ),
                    Obx(() => SvgPicture.asset(controller.getCurrentEmoji())),
                  ],
                ),
                const SizedBox(height: 24),
                Center(
                  child: Obx(
                    () => Text(
                      controller.selectedMood.value,
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.white),
                    ),
                  ),
                ),
                const Spacer(),
                Container(
                  width: double.infinity,
                  height: 50,
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () {},
                      borderRadius: BorderRadius.circular(12),
                      child: const Center(
                        child: Text(
                          'Continue',
                          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: Colors.black),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
