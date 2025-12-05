import 'package:evencirtest/utils/app_assets.dart';
import 'package:evencirtest/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class WorkoutCard extends StatelessWidget {
  const WorkoutCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              border: Border(left: BorderSide(color: const Color(0xFF32AAB7), width: 10)),
              color: AppColors.secondaryColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Column(
                      spacing: 4,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'December 22 - 25m - 30m',
                          style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
                        ),
                        const Text(
                          'Upper Body',
                          style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ],
                ),
                SvgPicture.asset(AppAssets.forwardArrow),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
