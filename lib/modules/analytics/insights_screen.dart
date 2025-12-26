import 'package:flutter/material.dart';
import 'package:kheznetdar/shared/styles/app_colors.dart';
import 'package:kheznetdar/shared/styles/app_text_styles.dart';

class InsightsScreen extends StatefulWidget {
  const InsightsScreen({super.key});

  @override
  State<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends State<InsightsScreen> {
  final List<Map<String, dynamic>> _insights = [
    {
      'type': 'spending',
      'title': 'Dining Out Increase',
      'message':
          'You spent 15% more on dining out this month (DZD 1,200 vs DZD 1,000 last month).',
      'impact': 'negative',
      'suggestion':
          'Consider cooking at home 2 more times per week to save ~DZD 300 monthly.',
      'icon': Icons.restaurant,
      'savingsPotential': 300,
    },
    {
      'type': 'savings',
      'title': 'Excellent Grocery Management',
      'message':
          'Your grocery spending is 10% below budget this month — great job!',
      'impact': 'positive',
      'suggestion':
          'Continue your meal planning strategy. You\'re on track to save DZD 500 this month.',
      'icon': Icons.shopping_cart,
      'savingsPotential': 500,
    },
    {
      'type': 'budget',
      'title': 'Entertainment Budget Alert',
      'message':
          'You\'ve used 85% of your entertainment budget with 10 days remaining.',
      'impact': 'warning',
      'suggestion':
          'Try free activities like hiking or community events for the rest of the month.',
      'icon': Icons.movie,
      'savingsPotential': 200,
    },
    {
      'type': 'opportunity',
      'title': 'Bill Optimization Opportunity',
      'message':
          'We found cheaper phone/internet plans that could save you DZD 200/month.',
      'impact': 'positive',
      'suggestion':
          'Review your current Ooredoo/Djezzy plans and consider switching to optimized packages.',
      'icon': Icons.bolt,
      'savingsPotential': 200,
    },
    {
      'type': 'local',
      'title': 'Local Market Opportunity',
      'message':
          'Buying fruits and vegetables from local souks could save you 20% on groceries.',
      'impact': 'positive',
      'suggestion':
          'Visit your local market on weekends for fresher produce at better prices.',
      'icon': Icons.local_grocery_store,
      'savingsPotential': 400,
    },
  ];

  final List<Map<String, dynamic>> _smartSuggestions = [
    {
      'title': 'Grocery Optimizer',
      'description':
          'Based on your patterns, bulk buying rice and oil could save DZD 150/month.',
      'icon': Icons.shopping_basket,
      'action': 'View Shopping List',
      'category': 'Food',
    },
    {
      'title': 'Seasonal Advice',
      'description':
          'Ramadan is coming up. Plan your iftar budget in advance to avoid overspending.',
      'icon': Icons.nights_stay,
      'action': 'Plan Budget',
      'category': 'Seasonal',
    },
    {
      'title': 'Spending Forecast',
      'description':
          'Based on current trends, you\'re on track to save DZD 1,200 this month.',
      'icon': Icons.trending_up,
      'action': 'See Projection',
      'category': 'Forecast',
    },
    {
      'title': 'Local Deals',
      'description':
          'Carrefour has 25% off on household items this week. Perfect time to stock up.',
      'icon': Icons.local_offer,
      'action': 'View Deals',
      'category': 'Deals',
    },
  ];

  final List<Map<String, dynamic>> _whatIfScenarios = [
    {
      'scenario': 'Buy New Smartphone',
      'cost': 35000,
      'impact': 'Would use 75% of your savings goal for this month',
      'recommendation':
          'Consider waiting for next month or look for installment plans',
    },
    {
      'scenario': 'Family Vacation',
      'cost': 80000,
      'impact': 'Would require 3 months of focused saving at current rate',
      'recommendation':
          'Start a dedicated vacation fund and save DZD 10,000/month',
    },
    {
      'scenario': 'Home Renovation',
      'cost': 150000,
      'impact': 'Major impact on emergency fund. Consider phased approach',
      'recommendation': 'Break into smaller projects over 6 months',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // AI Insights Header
            _buildInsightsHeader(),
            const SizedBox(height: 24),

            // Quick Stats
            _buildQuickStats(),
            const SizedBox(height: 24),

            // Spending Insights
            _buildSpendingInsights(),
            const SizedBox(height: 24),

            // Smart Suggestions
            _buildSmartSuggestions(),
            const SizedBox(height: 24),

            // What-If Scenarios
            _buildWhatIfScenarios(),
          ],
        ),
      ),
    );
  }

  Widget _buildInsightsHeader() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(
              Icons.auto_awesome,
              size: 48,
              color: AppColors.primary,
            ),
            const SizedBox(height: 16),
            const Text(
              'AI-Powered Financial Insights',
              style: AppTextStyles.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              'Personalized recommendations based on your Algerian spending patterns and local opportunities',
              style: AppTextStyles.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.update, size: 16, color: AppColors.primary),
                  SizedBox(width: 4),
                  Text(
                    'Updated 2 hours ago',
                    style: AppTextStyles.caption,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickStats() {
    int totalSavingsPotential = _insights.fold(
        0, (sum, insight) => sum + (insight['savingsPotential'] as int));
    int positiveInsights =
        _insights.where((insight) => insight['impact'] == 'positive').length;
    int alerts = _insights
        .where((insight) =>
            insight['impact'] == 'negative' || insight['impact'] == 'warning')
        .length;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text('This Month\'s Potential',
                style: AppTextStyles.headlineSmall),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(
                    'Savings Potential',
                    '${totalSavingsPotential} DZD',
                    Icons.savings,
                    AppColors.success),
                _buildStatItem('Positive Trends', '$positiveInsights',
                    Icons.thumb_up, AppColors.success),
                _buildStatItem('Areas to Watch', '$alerts', Icons.warning,
                    AppColors.warning),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpendingInsights() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text('Spending Insights', style: AppTextStyles.headlineSmall),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '${_insights.length} insights',
                style: AppTextStyles.caption.copyWith(color: AppColors.primary),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ..._insights.map((insight) => _buildInsightCard(insight)),
      ],
    );
  }

  Widget _buildSmartSuggestions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Smart Suggestions', style: AppTextStyles.headlineSmall),
        const SizedBox(height: 8),
        Text(
          'Personalized recommendations for Algerian consumers',
          style: AppTextStyles.bodySmall
              .copyWith(color: AppColors.onSurfaceVariant),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: _smartSuggestions
              .map((suggestion) => _buildSuggestionChip(suggestion))
              .toList(),
        ),
      ],
    );
  }

  Widget _buildWhatIfScenarios() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('What-If Scenarios', style: AppTextStyles.headlineSmall),
        const SizedBox(height: 8),
        Text(
          'See how major purchases would impact your finances',
          style: AppTextStyles.bodySmall
              .copyWith(color: AppColors.onSurfaceVariant),
        ),
        const SizedBox(height: 16),
        ..._whatIfScenarios.map((scenario) => _buildScenarioCard(scenario)),
      ],
    );
  }

  Widget _buildStatItem(
      String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: AppTextStyles.bodyLarge.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppTextStyles.caption,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildInsightCard(Map<String, dynamic> insight) {
    Color impactColor = _getImpactColor(insight['impact']);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: impactColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(insight['icon'], color: impactColor),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    insight['title'],
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (insight['savingsPotential'] > 0)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.success.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Save ${insight['savingsPotential']} DZD',
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.success,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              insight['message'],
              style: AppTextStyles.bodyMedium,
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(Icons.lightbulb_outline, color: impactColor, size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      insight['suggestion'],
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.onSurfaceVariant,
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

  Widget _buildSuggestionChip(Map<String, dynamic> suggestion) {
    return InkWell(
      onTap: () {
        // Handle suggestion tap
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.background),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Icon(suggestion['icon'],
                      size: 16, color: AppColors.primary),
                ),
                const SizedBox(width: 8),
                Text(
                  suggestion['category'],
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              suggestion['title'],
              style: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              suggestion['description'],
              style: AppTextStyles.bodySmall,
            ),
            const SizedBox(height: 8),
            Text(
              suggestion['action'],
              style: AppTextStyles.caption.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScenarioCard(Map<String, dynamic> scenario) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: AppColors.background,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  scenario['scenario'],
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${scenario['cost']} DZD',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.expense,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              scenario['impact'],
              style: AppTextStyles.bodySmall,
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.success.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                scenario['recommendation'],
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.success,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getImpactColor(String impact) {
    switch (impact) {
      case 'positive':
        return AppColors.success;
      case 'negative':
        return AppColors.error;
      case 'warning':
        return AppColors.warning;
      default:
        return AppColors.onSurfaceVariant;
    }
  }
}
