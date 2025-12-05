import 'package:evencirtest/utils/app_colors.dart';
import 'package:flutter/material.dart';

class HydrationCard extends StatelessWidget {
  const HydrationCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(color: AppColors.secondaryColor, borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '0%',
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF448AFF), // Blue
                        ),
                      ),
                      const SizedBox(height: 32),
                      const Text(
                        'Hydration',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      const SizedBox(height: 4),
                      Text('Log Now', style: TextStyle(fontSize: 14, color: Colors.grey[500])),
                    ],
                  ),
                ),
                SizedBox(
                  height: 150,
                  width: 160,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // Vertical Column of Dashes
                      Positioned(
                        right: 80,
                        top: 0,
                        bottom: 0,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(11, (index) {
                            bool isMajor = index == 0 || index == 5 || index == 10;
                            return Container(
                              width: isMajor ? 14 : 10,
                              height: isMajor ? 5 : 2,
                              decoration: BoxDecoration(
                                color: isMajor ? const Color(0xFF54B6EB) : const Color(0xFF28282A),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            );
                          }),
                        ),
                      ),

                      Positioned(
                        right: 102,
                        top: -5,
                        child: Text(
                          "2 L",
                          style: TextStyle(color: Colors.grey[400], fontSize: 13, fontWeight: FontWeight.w500),
                        ),
                      ),

                      // 0 L Label
                      Positioned(
                        right: 102,
                        bottom: -5,
                        child: Text(
                          "0 L",
                          style: TextStyle(color: Colors.grey[400], fontSize: 13, fontWeight: FontWeight.w500),
                        ),
                      ),

                      Positioned(
                        right: 0,
                        bottom: -5,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(width: 75, height: 1, color: const Color(0xFF2C2C2E)),
                            const SizedBox(width: 8),
                            const Text(
                              "0ml",
                              style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16),
            color: const Color(0xFF1B3D45),
            child: const Center(
              child: Text(
                '500 ml added to water log',
                style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
