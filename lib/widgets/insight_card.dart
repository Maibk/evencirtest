import 'package:evencirtest/utils/app_assets.dart';
import 'package:evencirtest/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class InsightCard extends StatelessWidget {
  final String title;
  final String? subtitle; // e.g. "Calories" or "kg"
  final String value;
  final String bottomText; // e.g. "1950 Remaining" or "Weight"
  final double? progress; // 0 to 1
  final Color? progressColor;
  final String? changeText; // e.g. "+1.6kg"
  final bool isPositiveChange;

  const InsightCard({
    super.key,
    required this.title,
    this.subtitle,
    required this.value,
    required this.bottomText,
    this.progress,
    this.progressColor,
    this.changeText,
    this.isPositiveChange = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(color: AppColors.secondaryColor, borderRadius: BorderRadius.circular(7)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    value,
                    style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(width: 4),
                    Text(
                      subtitle!,
                      style: const TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.w500),
                    ),
                  ],
                ],
              ),
              if (changeText != null)
                Row(
                  children: [
                    SvgPicture.asset(AppAssets.increaseIcon),
                    const SizedBox(width: 4),
                    Text(changeText!, style: TextStyle(color: Colors.grey[400], fontSize: 14)),
                  ],
                )
              else
                Text(bottomText == "Weight" ? "" : bottomText, style: TextStyle(color: Colors.grey[500], fontSize: 13)),
            ],
          ),
          SizedBox(height: 30),
          if (progress != null)
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('0', style: TextStyle(color: Colors.grey, fontSize: 15)),
                    const Text('2500', style: TextStyle(color: Colors.grey, fontSize: 15)),
                  ],
                ),
                const SizedBox(height: 4),
                Container(
                  height: 8,
                  width: double.infinity,
                  decoration: BoxDecoration(color: Colors.grey[800], borderRadius: BorderRadius.circular(6)),
                  child: Stack(
                    alignment: AlignmentGeometry.centerLeft,
                    children: [
                      LayoutBuilder(
                        builder: (context, constraints) {
                          return Container(
                            width: 70,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6),
                              gradient: const LinearGradient(
                                colors: [Color(0xFF7BBDE2), Color(0xFF69C0B1), Color(0xFF60C198)],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            )
          else
            Text(
              bottomText,
              style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w600),
            ),
        ],
      ),
    );
  }
}
