import 'package:flutter/material.dart';
import 'package:kheznetdar/shared/styles/app_colors.dart';
import 'package:kheznetdar/shared/styles/app_text_styles.dart';

class QuickStatsGrid extends StatelessWidget {
  final double moneySpent;
  final double moneySaved;
  final int billsDue;
  final double goalProgress;

  const QuickStatsGrid({
    super.key,
    required this.moneySpent,
    required this.moneySaved,
    required this.billsDue,
    required this.goalProgress,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.2,
      children: [
        _buildStatCard(
          'Money Spent',
          '\$$moneySpent',
          Icons.shopping_cart,
          AppColors.expense,
        ),
        _buildStatCard(
          'Money Saved',
          '\$$moneySaved',
          Icons.savings,
          AppColors.savings,
        ),
        _buildStatCard(
          'Bills Due',
          '$billsDue',
          Icons.receipt,
          AppColors.warning,
        ),
        _buildStatCard(
          'Goal Progress',
          '${(goalProgress * 100).toInt()}%',
          Icons.flag,
          AppColors.success,
        ),
      ],
    );
  }

  Widget _buildStatCard(
      String title, String value, IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: AppTextStyles.headlineSmall.copyWith(
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
