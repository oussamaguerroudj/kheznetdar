import 'package:flutter/material.dart';
import 'package:kheznetdar/app/routes.dart';
import 'package:kheznetdar/shared/styles/app_colors.dart';
import 'package:kheznetdar/shared/styles/app_text_styles.dart';

class BudgetOverviewScreen extends StatefulWidget {
  const BudgetOverviewScreen({super.key});

  @override
  State<BudgetOverviewScreen> createState() => _BudgetOverviewScreenState();
}

class _BudgetOverviewScreenState extends State<BudgetOverviewScreen> {
  final List<BudgetCategory> _budgetCategories = [
    BudgetCategory(
      name: 'Housing',
      allocated: 15000,
      spent: 12000,
      color: AppColors.primary,
      icon: Icons.home,
    ),
    BudgetCategory(
      name: 'Food & Groceries',
      allocated: 8000,
      spent: 6500,
      color: Colors.green,
      icon: Icons.shopping_cart,
    ),
    BudgetCategory(
      name: 'Transportation',
      allocated: 4000,
      spent: 3500,
      color: Colors.blue,
      icon: Icons.directions_car,
    ),
    BudgetCategory(
      name: 'Utilities',
      allocated: 3000,
      spent: 2800,
      color: Colors.orange,
      icon: Icons.bolt,
    ),
    BudgetCategory(
      name: 'Healthcare',
      allocated: 2000,
      spent: 1500,
      color: Colors.red,
      icon: Icons.medical_services,
    ),
    BudgetCategory(
      name: 'Entertainment',
      allocated: 2000,
      spent: 1800,
      color: Colors.purple,
      icon: Icons.movie,
    ),
    BudgetCategory(
      name: 'Savings',
      allocated: 5000,
      spent: 5000,
      color: AppColors.success,
      icon: Icons.savings,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final double totalAllocated =
        _budgetCategories.fold(0, (sum, category) => sum + category.allocated);
    final double totalSpent =
        _budgetCategories.fold(0, (sum, category) => sum + category.spent);
    final double remaining = totalAllocated - totalSpent;
    final double dailyPace = totalSpent / DateTime.now().day;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Budget Overview'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.pushNamed(context, Routes.createBudget);
            },
          ),
          IconButton(
            icon: const Icon(Icons.account_balance_wallet),
            onPressed: () {
              Navigator.pushNamed(context, Routes.budgetTemplates);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Budget Summary Card
            _buildBudgetSummary(
                totalAllocated, totalSpent, remaining, dailyPace),
            const SizedBox(height: 24),

            // Budget Categories
            Text('Budget Categories', style: AppTextStyles.headlineSmall),
            const SizedBox(height: 16),
            ..._budgetCategories
                .map((category) => _buildCategoryCard(category)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, Routes.createBudget);
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildBudgetSummary(
      double allocated, double spent, double remaining, double dailyPace) {
    final double percentage = spent / allocated;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total Budget', style: AppTextStyles.bodyMedium),
                Text('${allocated.toInt()} DZD',
                    style: AppTextStyles.headlineSmall),
              ],
            ),
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: percentage,
              backgroundColor: AppColors.background,
              color: percentage > 0.8 ? AppColors.error : AppColors.primary,
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Spent', style: AppTextStyles.bodySmall),
                    Text('${spent.toInt()} DZD',
                        style: AppTextStyles.bodyMedium
                            .copyWith(color: AppColors.error)),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('Remaining', style: AppTextStyles.bodySmall),
                    Text('${remaining.toInt()} DZD',
                        style: AppTextStyles.bodyMedium
                            .copyWith(color: AppColors.success)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text('Daily Pace: ${dailyPace.toInt()} DZD/day',
                style: AppTextStyles.caption
                    .copyWith(color: AppColors.onSurfaceVariant)),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard(BudgetCategory category) {
    final double percentage = category.spent / category.allocated;
    final double remaining = category.allocated - category.spent;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: category.color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(category.icon, color: category.color, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(category.name, style: AppTextStyles.bodyMedium),
                      Text(
                          '${category.spent.toInt()} / ${category.allocated.toInt()} DZD',
                          style: AppTextStyles.bodySmall),
                    ],
                  ),
                ),
                Text('${(percentage * 100).toInt()}%',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: percentage > 0.8
                          ? AppColors.error
                          : AppColors.onSurface,
                    )),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: percentage,
              backgroundColor: AppColors.background,
              color: percentage > 0.8 ? AppColors.error : category.color,
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Remaining: ${remaining.toInt()} DZD',
                    style: AppTextStyles.caption),
                if (remaining < category.allocated * 0.2)
                  Text('Low budget!',
                      style: AppTextStyles.caption
                          .copyWith(color: AppColors.error)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class BudgetCategory {
  final String name;
  final double allocated;
  final double spent;
  final Color color;
  final IconData icon;

  BudgetCategory({
    required this.name,
    required this.allocated,
    required this.spent,
    required this.color,
    required this.icon,
  });
}
