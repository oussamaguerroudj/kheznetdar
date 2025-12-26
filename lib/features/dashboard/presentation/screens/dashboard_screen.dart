import 'package:flutter/material.dart';
import 'package:kheznetdar/app/routes.dart';
import 'package:kheznetdar/shared/styles/app_colors.dart';
import 'package:kheznetdar/shared/styles/app_text_styles.dart';

// ✅ CORRECTED IMPORTS - using your actual file structure
import 'package:kheznetdar/modules/transactions/transaction_history_screen.dart';
import 'package:kheznetdar/modules/budget/budget_overview_screen.dart';
import 'package:kheznetdar/modules/analytics/analytics_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const DashboardHomeScreen(),
    const TransactionHistoryScreen(),
    const BudgetOverviewScreen(),
    const AnalyticsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'Transactions',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet),
            label: 'Budget',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.analytics),
            label: 'Analytics',
          ),
        ],
      ),
    );
  }
}

class DashboardHomeScreen extends StatelessWidget {
  const DashboardHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('KheznetDar'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        actions: [
          // Profile Icon
          IconButton(
            icon: const Icon(Icons.person, color: Colors.white),
            onPressed: () {
              Navigator.pushNamed(context, Routes.profile);
            },
          ),
          // Settings Icon - ADD THIS
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Section
            _buildWelcomeSection(),
            const SizedBox(height: 24),

            // Quick Stats
            _buildQuickStats(),
            const SizedBox(height: 24),

            // Main Features Grid
            _buildFeaturesGrid(context),
            const SizedBox(height: 24),

            // Recent Transactions Preview
            _buildRecentTransactionsPreview(),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeSection() {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: AppColors.primary,
              child: Icon(Icons.person, color: Colors.white, size: 30),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Welcome back!', style: AppTextStyles.headlineSmall),
                  SizedBox(height: 4),
                  Text('Ready to manage your finances?',
                      style: AppTextStyles.bodyMedium),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickStats() {
    return const Row(
      children: [
        Expanded(
          child: _StatCard(
            title: 'Balance',
            value: '45,000 DZD',
            icon: Icons.account_balance_wallet,
            color: AppColors.primary,
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            title: 'This Month',
            value: '12,500 DZD',
            icon: Icons.trending_up,
            color: AppColors.success,
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturesGrid(BuildContext context) {
    final List<DashboardFeature> features = [
      DashboardFeature(
        title: 'Transactions',
        subtitle: 'View & manage transactions',
        icon: Icons.receipt_long,
        color: Colors.green,
        onTap: () => Navigator.pushNamed(context, Routes.transactionHistory),
      ),
      DashboardFeature(
        title: 'Budget',
        subtitle: 'Plan & track spending',
        icon: Icons.account_balance_wallet,
        color: Colors.blue,
        onTap: () => Navigator.pushNamed(context, Routes.budgetOverview),
      ),
      DashboardFeature(
        title: 'Analytics',
        subtitle: 'Insights & reports',
        icon: Icons.analytics,
        color: Colors.purple,
        onTap: () => Navigator.pushNamed(context, Routes.analytics),
      ),
      DashboardFeature(
        title: 'Savings',
        subtitle: 'Goals & progress',
        icon: Icons.savings,
        color: Colors.orange,
        onTap: () => Navigator.pushNamed(context, Routes.goalsOverview),
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.2,
      ),
      itemCount: features.length,
      itemBuilder: (context, index) {
        final feature = features[index];
        return _FeatureCard(feature: feature);
      },
    );
  }

  Widget _buildRecentTransactionsPreview() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Recent Transactions',
                    style: AppTextStyles.headlineSmall),
                TextButton(
                  onPressed: () {
                    // Navigate to full transactions
                  },
                  child: const Text('View All'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildTransactionItem('Grocery Store', 'Food', -2500, true),
            _buildTransactionItem('Salary', 'Income', 45000, false),
            _buildTransactionItem('Electricity Bill', 'Utilities', -1800, true),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionItem(
      String title, String category, double amount, bool isExpense) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: isExpense
              ? AppColors.expense.withValues(alpha: 0.1)
              : AppColors.income.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          isExpense ? Icons.arrow_upward : Icons.arrow_downward,
          color: isExpense ? AppColors.expense : AppColors.income,
          size: 20,
        ),
      ),
      title: Text(title, style: AppTextStyles.bodyMedium),
      subtitle: Text(category, style: AppTextStyles.bodySmall),
      trailing: Text(
        '${isExpense ? '-' : '+'}${amount.abs()} DZD',
        style: AppTextStyles.bodyMedium.copyWith(
          color: isExpense ? AppColors.expense : AppColors.income,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 8),
            Text(value, style: AppTextStyles.headlineSmall),
            const SizedBox(height: 4),
            Text(title, style: AppTextStyles.bodySmall),
          ],
        ),
      ),
    );
  }
}

class DashboardFeature {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  DashboardFeature({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });
}

class _FeatureCard extends StatelessWidget {
  final DashboardFeature feature;

  const _FeatureCard({required this.feature});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: feature.onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: feature.color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(feature.icon, color: feature.color, size: 24),
              ),
              const SizedBox(height: 8),
              Text(
                feature.title,
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                feature.subtitle,
                style: AppTextStyles.caption,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
