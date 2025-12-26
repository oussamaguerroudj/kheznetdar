import 'package:flutter/material.dart';
import 'package:kheznetdar/modules/budget/create_budget_screen.dart'; // ADD THIS IMPORT
import 'package:kheznetdar/shared/styles/app_colors.dart';
import 'package:kheznetdar/shared/styles/app_text_styles.dart';

class BudgetTemplatesScreen extends StatelessWidget {
  const BudgetTemplatesScreen({super.key});

  final List<BudgetTemplate> _templates = const [
    BudgetTemplate(
      name: '50/30/20 Rule',
      description:
          'The classic budgeting rule: 50% for needs, 30% for wants, and 20% for savings',
      successRate: 85,
      userRating: 4.8,
      reviews: 1247,
      bestFor: 'Beginners, General use',
      features: ['Simple to follow', 'Balanced approach', 'Focus on savings'],
    ),
    BudgetTemplate(
      name: 'Family-Focused Plan',
      description:
          'Optimized for families with children, focusing on education and healthcare',
      successRate: 78,
      userRating: 4.5,
      reviews: 892,
      bestFor: 'Families, Parents',
      features: [
        'Education focus',
        'Healthcare allocation',
        'Family activities'
      ],
    ),
    BudgetTemplate(
      name: 'Student Budget Plan',
      description:
          'Perfect for students managing limited income with education expenses',
      successRate: 82,
      userRating: 4.6,
      reviews: 567,
      bestFor: 'Students, Young adults',
      features: [
        'Education priority',
        'Entertainment balance',
        'Low income optimized'
      ],
    ),
    BudgetTemplate(
      name: 'Algerian Household',
      description:
          'Tailored specifically for Algerian family expenses and local cost of living',
      successRate: 90,
      userRating: 4.9,
      reviews: 2103,
      bestFor: 'Algerian families, Local optimization',
      features: [
        'Local cost adjusted',
        'Cultural considerations',
        'Proven success'
      ],
    ),
    BudgetTemplate(
      name: 'Zero-Based Budget',
      description: 'Every dollar has a job - income minus expenses equals zero',
      successRate: 88,
      userRating: 4.7,
      reviews: 1567,
      bestFor: 'Detailed planners, Debt reduction',
      features: ['No money unallocated', 'Debt focus', 'Maximum control'],
    ),
    BudgetTemplate(
      name: 'Envelope System',
      description:
          'Digital envelope system for cash-style budgeting with categories',
      successRate: 79,
      userRating: 4.4,
      reviews: 934,
      bestFor: 'Visual learners, Cash users',
      features: ['Category limits', 'Spending control', 'Visual tracking'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Budget Templates'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Choose Your Budget Strategy',
              style: AppTextStyles.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Select a template that matches your financial goals and lifestyle',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),
            ..._templates
                .map((template) => _buildTemplateCard(template, context)),
          ],
        ),
      ),
    );
  }

  Widget _buildTemplateCard(BudgetTemplate template, BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(template.name, style: AppTextStyles.headlineSmall),
                      const SizedBox(height: 4),
                      Text(template.description,
                          style: AppTextStyles.bodyMedium),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: template.successRate >= 80
                        ? AppColors.success.withOpacity(0.1)
                        : template.successRate >= 70
                            ? AppColors.warning.withOpacity(0.1)
                            : AppColors.error.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '${template.successRate}% Success',
                    style: AppTextStyles.caption.copyWith(
                      color: template.successRate >= 80
                          ? AppColors.success
                          : template.successRate >= 70
                              ? AppColors.warning
                              : AppColors.error,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // User Rating
            Row(
              children: [
                Icon(Icons.star, color: Colors.amber, size: 16),
                const SizedBox(width: 4),
                Text(template.userRating.toString(),
                    style: AppTextStyles.bodySmall),
                const SizedBox(width: 8),
                Text('(${template.reviews} reviews)',
                    style: AppTextStyles.caption),
              ],
            ),
            const SizedBox(height: 12),

            // Best For
            Text('Best for: ${template.bestFor}',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.onSurfaceVariant,
                )),
            const SizedBox(height: 12),

            // Features
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: template.features.map((feature) {
                return Chip(
                  label: Text(feature, style: AppTextStyles.caption),
                  backgroundColor: AppColors.primary.withOpacity(0.1),
                  visualDensity: VisualDensity.compact,
                );
              }).toList(),
            ),
            const SizedBox(height: 16),

            // Use Template Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Apply template logic
                  _showTemplatePreview(context, template);
                },
                child: const Text('Use This Template'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showTemplatePreview(BuildContext context, BudgetTemplate template) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Apply ${template.name}',
                  style: AppTextStyles.headlineSmall),
              const SizedBox(height: 16),
              Text(template.description, style: AppTextStyles.bodyMedium),
              const SizedBox(height: 24),
              Text('This template will:',
                  style: AppTextStyles.bodyMedium
                      .copyWith(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              ...template.features
                  .map((feature) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            Icon(Icons.check_circle,
                                color: AppColors.success, size: 16),
                            const SizedBox(width: 8),
                            Text(feature, style: AppTextStyles.bodyMedium),
                          ],
                        ),
                      ))
                  .toList(), // ADD .toList() here
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        // Navigate to create budget with template
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const CreateBudgetScreen(), // FIXED
                          ),
                        );
                      },
                      child: const Text('Apply Template'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class BudgetTemplate {
  final String name;
  final String description;
  final int successRate;
  final double userRating;
  final int reviews;
  final String bestFor;
  final List<String> features;

  const BudgetTemplate({
    required this.name,
    required this.description,
    required this.successRate,
    required this.userRating,
    required this.reviews,
    required this.bestFor,
    required this.features,
  });
}
