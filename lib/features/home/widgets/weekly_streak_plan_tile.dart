import 'package:anyfest/core/theme.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class WeeklyStreakPlanTile extends StatelessWidget {
  const WeeklyStreakPlanTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppTheme.primaryGradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: .center,
        children: [
          Row(
            mainAxisAlignment: .center,
            crossAxisAlignment: .center,
            children: [
              Icon(LucideIcons.flame, size: 36, color: Colors.white),
              SizedBox(width: 8),
              Flexible(
                fit: FlexFit.loose,
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    const Text(
                      "5 Day Streak!",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: .bold,
                      ),
                    ),
                    Text(
                      "Keep your progress",
                      style: TextStyle(color: Colors.white60, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: .center,
                    children: [
                      Text(
                        "0",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: .bold,
                          fontSize: 22,
                        ),
                      ),
                      Text(
                        "Best Streak",
                        style: TextStyle(color: Colors.white60, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                Container(height: 30, width: 1, color: Colors.white60),
                Expanded(
                  child: Column(
                    crossAxisAlignment: .center,
                    children: [
                      Text(
                        "0",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: .bold,
                          fontSize: 22,
                        ),
                      ),
                      Text(
                        "Total Meals",
                        style: TextStyle(color: Colors.white60, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: const Text(
                  "Today's Progress",
                  style: TextStyle(color: Colors.white60),
                ),
              ),
              Text(
                "0/5 meals",
                style: TextStyle(color: Colors.white60, fontWeight: .bold),
              ),
            ],
          ),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            borderRadius: BorderRadius.circular(6),
            color: Colors.white,
            minHeight: 8,
            backgroundColor: Colors.white60,
            value: .4,
          ),
        ],
      ),
    );
  }
}
