// modules/analytics/analytics_screen.dart
import 'package:flutter/material.dart';
import 'package:kheznetdar/shared/styles/app_colors.dart';
import 'package:kheznetdar/shared/styles/app_text_styles.dart';
import 'package:kheznetdar/modules/analytics/insights_screen.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  String _selectedPeriod = 'This Month';
  final List<String> _periods = [
    'This Week',
    'This Month',
    '3 Months',
    'This Year',
    'Custom'
  ];

  final Map<String, double> _currentMonthSpending = {
    'Housing': 12000.00,
    'Food & Groceries': 6500.00,
    'Transportation': 3500.00,
    'Utilities': 2800.00,
    'Healthcare': 1500.00,
    'Entertainment': 1800.00,
    'Education': 2000.00,
    'Savings': 5000.00,
    'Other': 1200.00,
  };

  final Map<String, double> _previousMonthSpending = {
    'Housing': 11500.00,
    'Food & Groceries': 7200.00,
    'Transportation': 3200.00,
    'Utilities': 2600.00,
    'Healthcare': 1400.00,
    'Entertainment': 2200.00,
    'Education': 1800.00,
    'Savings': 4500.00,
    'Other': 1000.00,
  };

  final List<Map<String, dynamic>> _monthlyComparison = [
    {
      'month': 'Jan',
      'income': 45000.0,
      'expenses': 32000.0,
      'savings': 13000.0
    },
    {
      'month': 'Feb',
      'income': 42000.0,
      'expenses': 31000.0,
      'savings': 11000.0
    },
    {
      'month': 'Mar',
      'income': 48000.0,
      'expenses': 35000.0,
      'savings': 13000.0
    },
    {
      'month': 'Apr',
      'income': 46000.0,
      'expenses': 33000.0,
      'savings': 13000.0
    },
  ];

  final List<Map<String, dynamic>> _spendingTrends = [
    {'week': 'Week 1', 'amount': 8000.0, 'category': 'Housing'},
    {'week': 'Week 2', 'amount': 12000.0, 'category': 'Food'},
    {'week': 'Week 3', 'amount': 9000.0, 'category': 'Transport'},
    {'week': 'Week 4', 'amount': 7000.0, 'category': 'Utilities'},
  ];

  @override
  Widget build(BuildContext context) {
    double totalCurrentSpending =
        _currentMonthSpending.values.reduce((a, b) => a + b);
    double totalPreviousSpending =
        _previousMonthSpending.values.reduce((a, b) => a + b);
    double totalIncome = _monthlyComparison.last['income'] as double;
    double savingsRate =
        ((totalIncome - totalCurrentSpending) / totalIncome) * 100;
    double spendingChange = ((totalCurrentSpending - totalPreviousSpending) /
            totalPreviousSpending) *
        100;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Analytics'),
        actions: [
          IconButton(
            icon: const Icon(Icons.auto_awesome),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const InsightsScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              // Navigate to profile
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Period Selector
            _buildPeriodSelector(),
            const SizedBox(height: 24),

            // Key Metrics with Comparison
            _buildKeyMetrics(
                totalIncome, totalCurrentSpending, savingsRate, spendingChange),
            const SizedBox(height: 24),

            // Spending Breakdown Pie Chart
            _buildSpendingPieChart(totalCurrentSpending),
            const SizedBox(height: 24),

            // Category Comparison
            _buildCategoryComparison(),
            const SizedBox(height: 24),

            // Income vs Expenses Timeline
            _buildIncomeExpenseChart(),
            const SizedBox(height: 24),

            // Spending Trends
            _buildSpendingTrends(),
            const SizedBox(height: 24),

            // Monthly Trends
            _buildMonthlyTrends(),
          ],
        ),
      ),
    );
  }

  Widget _buildPeriodSelector() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: _periods.map((period) {
          bool isSelected = _selectedPeriod == period;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(period),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _selectedPeriod = period;
                });
              },
              selectedColor: AppColors.primary,
              labelStyle: AppTextStyles.bodyMedium.copyWith(
                color: isSelected ? Colors.white : AppColors.onSurface,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildKeyMetrics(double income, double expenses, double savingsRate,
      double spendingChange) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Financial Summary', style: AppTextStyles.headlineSmall),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: spendingChange <= 0
                        ? AppColors.success.withOpacity(0.1)
                        : AppColors.error.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        spendingChange <= 0
                            ? Icons.arrow_downward
                            : Icons.arrow_upward,
                        size: 12,
                        color: spendingChange <= 0
                            ? AppColors.success
                            : AppColors.error,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${spendingChange.abs().toStringAsFixed(1)}%',
                        style: AppTextStyles.caption.copyWith(
                          color: spendingChange <= 0
                              ? AppColors.success
                              : AppColors.error,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildMetricItem('Income', '${income.toInt()} DZD',
                    AppColors.income, Icons.arrow_upward),
                _buildMetricItem('Expenses', '${expenses.toInt()} DZD',
                    AppColors.expense, Icons.arrow_downward),
                _buildMetricItem(
                    'Savings Rate',
                    '${savingsRate.toStringAsFixed(1)}%',
                    AppColors.savings,
                    Icons.savings),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpendingPieChart(double totalSpending) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Spending Breakdown', style: AppTextStyles.headlineSmall),
                IconButton(
                  icon: const Icon(Icons.pie_chart),
                  onPressed: () {},
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              height: 200,
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: SweepGradient(
                              colors: [
                                AppColors.primary,
                                AppColors.secondary,
                                Colors.green,
                                Colors.orange,
                                Colors.red,
                                Colors.purple,
                                Colors.blue,
                                Colors.teal,
                                Colors.pink,
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Column(
                      children: _currentMonthSpending.entries.map((entry) {
                        double percentage = (entry.value / totalSpending) * 100;
                        return _buildPieChartLegend(
                            entry.key, entry.value, percentage);
                      }).toList(),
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

  Widget _buildCategoryComparison() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Category Comparison', style: AppTextStyles.headlineSmall),
            const SizedBox(height: 8),
            Text('Current Month vs Previous Month',
                style: AppTextStyles.bodySmall),
            const SizedBox(height: 16),
            ..._currentMonthSpending.entries.map((entry) {
              double currentAmount = entry.value;
              double previousAmount = _previousMonthSpending[entry.key] ?? 0;
              double change = previousAmount > 0
                  ? ((currentAmount - previousAmount) / previousAmount) * 100
                  : 0;
              bool isIncrease = change > 0;

              return _buildComparisonRow(
                  entry.key, currentAmount, previousAmount, change, isIncrease);
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildIncomeExpenseChart() {
    double maxValue = _monthlyComparison.fold(
        0.0,
        (max, month) => (month['income'] as double) > max
            ? (month['income'] as double)
            : max);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Income vs Expenses Timeline',
                style: AppTextStyles.headlineSmall),
            const SizedBox(height: 16),
            Container(
              height: 200,
              child: Column(
                children: [
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: _monthlyComparison.map((month) {
                        double incomeHeight =
                            ((month['income'] as double) / maxValue) * 120;
                        double expenseHeight =
                            ((month['expenses'] as double) / maxValue) * 120;
                        double savingsHeight =
                            ((month['savings'] as double) / maxValue) * 120;

                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: Column(
                              children: [
                                Expanded(
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Expanded(
                                        child: Container(
                                          margin:
                                              const EdgeInsets.only(right: 1),
                                          decoration: BoxDecoration(
                                            color: AppColors.income,
                                            borderRadius:
                                                BorderRadius.circular(2),
                                          ),
                                          height: incomeHeight,
                                        ),
                                      ),
                                      Expanded(
                                        child: Container(
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 1),
                                          decoration: BoxDecoration(
                                            color: AppColors.expense,
                                            borderRadius:
                                                BorderRadius.circular(2),
                                          ),
                                          height: expenseHeight,
                                        ),
                                      ),
                                      Expanded(
                                        child: Container(
                                          margin:
                                              const EdgeInsets.only(left: 1),
                                          decoration: BoxDecoration(
                                            color: AppColors.savings,
                                            borderRadius:
                                                BorderRadius.circular(2),
                                          ),
                                          height: savingsHeight,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(month['month'] as String,
                                    style: AppTextStyles.bodySmall),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildChartLegend('Income', AppColors.income),
                      const SizedBox(width: 16),
                      _buildChartLegend('Expenses', AppColors.expense),
                      const SizedBox(width: 16),
                      _buildChartLegend('Savings', AppColors.savings),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpendingTrends() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Weekly Spending Trends', style: AppTextStyles.headlineSmall),
            const SizedBox(height: 16),
            Container(
              height: 150,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: _spendingTrends.map((week) {
                  double height = ((week['amount'] as double) / 15000) * 100;
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Column(
                        children: [
                          Container(
                            width: 20,
                            height: height,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(week['week'] as String,
                              style: AppTextStyles.caption,
                              textAlign: TextAlign.center),
                          Text('${(week['amount'] as double).toInt()} DZD',
                              style: AppTextStyles.caption,
                              textAlign: TextAlign.center),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthlyTrends() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Monthly Performance', style: AppTextStyles.headlineSmall),
            const SizedBox(height: 16),
            ..._monthlyComparison.map((month) {
              double net =
                  (month['income'] as double) - (month['expenses'] as double);
              double savingsRate = (net / (month['income'] as double)) * 100;
              bool isPositive = net >= 0;

              return _buildTrendItem(
                month['month'] as String,
                month['income'] as double,
                month['expenses'] as double,
                net,
                savingsRate,
                isPositive,
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricItem(
      String label, String value, Color color, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 8),
        Text(value,
            style: AppTextStyles.bodyLarge
                .copyWith(color: color, fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        Text(label,
            style: AppTextStyles.bodySmall
                .copyWith(color: AppColors.onSurfaceVariant)),
      ],
    );
  }

  Widget _buildPieChartLegend(
      String category, double amount, double percentage) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                  color: _getCategoryColor(category), shape: BoxShape.circle)),
          const SizedBox(width: 8),
          Expanded(child: Text(category, style: AppTextStyles.bodySmall)),
          Text('${percentage.toStringAsFixed(1)}%',
              style: AppTextStyles.bodySmall
                  .copyWith(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildComparisonRow(String category, double current, double previous,
      double change, bool isIncrease) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
              flex: 3, child: Text(category, style: AppTextStyles.bodyMedium)),
          Expanded(
              flex: 2,
              child: Text('${current.toInt()} DZD',
                  style: AppTextStyles.bodySmall, textAlign: TextAlign.right)),
          Expanded(
            flex: 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(isIncrease ? Icons.arrow_upward : Icons.arrow_downward,
                    size: 12,
                    color: isIncrease ? AppColors.error : AppColors.success),
                const SizedBox(width: 4),
                Text('${change.abs().toStringAsFixed(1)}%',
                    style: AppTextStyles.bodySmall.copyWith(
                        color:
                            isIncrease ? AppColors.error : AppColors.success)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChartLegend(String label, Color color) {
    return Row(
      children: [
        Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
                color: color, borderRadius: BorderRadius.circular(2))),
        const SizedBox(width: 4),
        Text(label, style: AppTextStyles.bodySmall),
      ],
    );
  }

  Widget _buildTrendItem(String month, double income, double expenses,
      double net, double savingsRate, bool isPositive) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: isPositive
              ? AppColors.success.withOpacity(0.1)
              : AppColors.error.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(isPositive ? Icons.trending_up : Icons.trending_down,
            color: isPositive ? AppColors.success : AppColors.error),
      ),
      title: Text('$month Performance', style: AppTextStyles.bodyMedium),
      subtitle: Text('Savings Rate: ${savingsRate.toStringAsFixed(1)}%',
          style: AppTextStyles.bodySmall),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text('${net.toInt()} DZD',
              style: AppTextStyles.bodyMedium.copyWith(
                  color: isPositive ? AppColors.success : AppColors.error,
                  fontWeight: FontWeight.w600)),
          Text(isPositive ? 'Surplus' : 'Deficit',
              style: AppTextStyles.caption
                  .copyWith(color: AppColors.onSurfaceVariant)),
        ],
      ),
    );
  }

  Color _getCategoryColor(String category) {
    final colors = {
      'Housing': AppColors.primary,
      'Food & Groceries': Colors.green,
      'Transportation': Colors.blue,
      'Utilities': Colors.orange,
      'Healthcare': Colors.red,
      'Entertainment': Colors.purple,
      'Education': Colors.teal,
      'Savings': AppColors.success,
      'Other': Colors.grey,
    };
    return colors[category] ?? AppColors.onSurfaceVariant;
  }
}
