import 'package:evencirtest/model/mood_options.dart';
import 'package:evencirtest/utils/app_assets.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'dart:math' as math;

class MoodController extends GetxController {
  var angle = 0.0.obs;
  var selectedMood = 'Content'.obs;

  final List<MoodOption> moods = [
    MoodOption(name: 'Content', emoji: AppAssets.contentImage, angle: 0.0, color1: const Color(0xFFFF9D7E), color2: const Color(0xFF7EDDB5)),
    MoodOption(
      name: 'Peaceful',
      emoji: AppAssets.peacefulImage,
      angle: math.pi * 0.4,
      color1: const Color(0xFFFF9D7E),
      color2: const Color(0xFFB09EFF),
    ),
    MoodOption(name: 'Happy', emoji: AppAssets.happyImage, angle: math.pi * 0.8, color1: const Color(0xFFFF9D7E), color2: const Color(0xFF7EDDB5)),
    MoodOption(name: 'Calm', emoji: AppAssets.calmImage, angle: math.pi * 1.0, color1: const Color(0xFFFF9D7E), color2: const Color(0xFF7EDDB5)),
  ];

  void updateAngle(double newAngle) {
    angle.value = newAngle;
    selectedMood.value = _getMoodFromAngle(newAngle);
  }

  String _getMoodFromAngle(double angle) {
    double normalizedAngle = angle % (2 * math.pi);
    if (normalizedAngle < math.pi * 0.5) return 'Content';
    if (normalizedAngle < math.pi * 1.0) return 'Peaceful';
    if (normalizedAngle < math.pi * 1.5) return 'Happy';
    return 'Calm';
  }

  String getCurrentEmoji() {
    final mood = moods.firstWhere((m) => m.name == selectedMood.value);
    return mood.emoji;
  }
}
