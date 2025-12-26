import 'package:flutter/material.dart';
import 'package:kheznetdar/shared/styles/app_colors.dart';
import 'package:kheznetdar/shared/styles/app_text_styles.dart';

class MonthlySummaryCard extends StatelessWidget {
  final double income;
  final double expenses;
  final double netBalance;
  final double previousMonthBalance;

  const MonthlySummaryCard({
    super.key,
    required this.income,
    required this.expenses,
    required this.netBalance,
    required this.previousMonthBalance,
  });

  double get _progressChange {
    if (previousMonthBalance == 0) return 0;
    return ((netBalance - previousMonthBalance) / previousMonthBalance.abs()) *
        100;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Monthly Summary',
              style: AppTextStyles.headlineSmall,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildAmountColumn('Income', income, AppColors.income),
                _buildAmountColumn('Expenses', expenses, AppColors.expense),
                _buildAmountColumn(
                  'Net Balance',
                  netBalance,
                  netBalance >= 0 ? AppColors.income : AppColors.expense,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(
                    _progressChange >= 0
                        ? Icons.trending_up
                        : Icons.trending_down,
                    color: _progressChange >= 0
                        ? AppColors.success
                        : AppColors.error,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '${_progressChange >= 0 ? '+' : ''}${_progressChange.toStringAsFixed(1)}% from last month',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: _progressChange >= 0
                            ? AppColors.success
                            : AppColors.error,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAmountColumn(String label, double amount, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '${amount >= 0 ? '+' : '-'}\$${amount.abs().toStringAsFixed(2)}',
          style: AppTextStyles.bodyLarge.copyWith(
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
