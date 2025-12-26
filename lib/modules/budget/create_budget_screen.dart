import 'package:flutter/material.dart';
import 'package:kheznetdar/shared/styles/app_colors.dart';
import 'package:kheznetdar/shared/styles/app_text_styles.dart';
import 'package:kheznetdar/shared/widgets/custom_button.dart';
import 'package:kheznetdar/shared/widgets/custom_text_field.dart';

class CreateBudgetScreen extends StatefulWidget {
  final bool isEditing;
  final Map<String, dynamic>? existingBudget;

  const CreateBudgetScreen({
    super.key,
    this.isEditing = false,
    this.existingBudget,
  });

  @override
  State<CreateBudgetScreen> createState() => _CreateBudgetScreenState();
}

class _CreateBudgetScreenState extends State<CreateBudgetScreen> {
  int _selectedMethod = 0;
  final _incomeController = TextEditingController();
  final Map<String, double> _customAllocations = {
    'Housing': 30.0,
    'Food & Groceries': 15.0,
    'Transportation': 12.0,
    'Utilities': 8.0,
    'Healthcare': 8.0,
    'Education': 10.0,
    'Entertainment': 7.0,
    'Savings': 10.0,
  };

  final Map<String, Map<String, dynamic>> _recommendedRanges = {
    'Housing': {'min': 25.0, 'max': 35.0, 'recommended': 30.0},
    'Food & Groceries': {'min': 10.0, 'max': 15.0, 'recommended': 12.0},
    'Transportation': {'min': 10.0, 'max': 15.0, 'recommended': 12.0},
    'Utilities': {'min': 5.0, 'max': 10.0, 'recommended': 7.0},
    'Healthcare': {'min': 5.0, 'max': 10.0, 'recommended': 8.0},
    'Education': {'min': 5.0, 'max': 15.0, 'recommended': 10.0},
    'Entertainment': {'min': 5.0, 'max': 10.0, 'recommended': 8.0},
    'Savings': {'min': 10.0, 'max': 20.0, 'recommended': 15.0},
  };

  final List<BudgetTemplate> _templates = [
    BudgetTemplate(
      name: '50/30/20 Rule',
      description: '50% Needs, 30% Wants, 20% Savings',
      allocations: {'Needs': 50.0, 'Wants': 30.0, 'Savings': 20.0},
      successRate: 85,
    ),
    BudgetTemplate(
      name: 'Family-Focused Plan',
      description: 'Optimized for families with children',
      allocations: {
        'Housing': 30.0,
        'Food': 20.0,
        'Education': 15.0,
        'Savings': 10.0,
        'Other': 25.0
      },
      successRate: 78,
    ),
    BudgetTemplate(
      name: 'Student Budget Plan',
      description: 'Perfect for students and young adults',
      allocations: {
        'Housing': 25.0,
        'Food': 15.0,
        'Education': 20.0,
        'Entertainment': 15.0,
        'Savings': 5.0,
        'Other': 20.0
      },
      successRate: 82,
    ),
    BudgetTemplate(
      name: 'Algerian Household',
      description: 'Tailored for Algerian family expenses',
      allocations: {
        'Housing': 35.0,
        'Food': 25.0,
        'Transport': 10.0,
        'Utilities': 8.0,
        'Savings': 7.0,
        'Other': 15.0
      },
      successRate: 90,
    ),
  ];

  @override
  void initState() {
    super.initState();
    if (widget.isEditing && widget.existingBudget != null) {
      // Load existing budget data
      _incomeController.text = widget.existingBudget!['income'].toString();
      // Load allocations...
    }
  }

  double get _totalAllocation {
    return _customAllocations.values.fold(0, (sum, value) => sum + value);
  }

  void _applyTemplate(BudgetTemplate template) {
    setState(() {
      // Convert template allocations to custom format
      // This is simplified - you'd need proper mapping logic
      _customAllocations.forEach((key, value) {
        _customAllocations[key] =
            _recommendedRanges[key]?['recommended'] ?? 10.0;
      });
    });
  }

  void _saveBudget() {
    if (_incomeController.text.isEmpty) return;

    final double income = double.tryParse(_incomeController.text) ?? 0;
    if (income <= 0) return;

    // Calculate actual amounts based on percentages
    final Map<String, double> actualAmounts = {};
    _customAllocations.forEach((category, percentage) {
      actualAmounts[category] = (income * percentage / 100);
    });

    // Save budget logic here
    print('Budget saved: $actualAmounts');

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEditing ? 'Edit Budget' : 'Create Budget'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Monthly Income
            CustomTextField(
              controller: _incomeController,
              label: 'Monthly Income (DZD)',
              hintText: 'Enter your monthly income',
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 24),

            // Method Selection
            Text('Budget Method', style: AppTextStyles.headlineSmall),
            const SizedBox(height: 16),
            _buildMethodSelection(),
            const SizedBox(height: 24),

            // Content based on selection
            _selectedMethod == 0
                ? _buildTemplateSelection()
                : _buildCustomAllocation(),

            const SizedBox(height: 80),
          ],
        ),
      ),
      bottomNavigationBar: _buildActionButtons(),
    );
  }

  Widget _buildMethodSelection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildMethodOption(
              title: 'Smart Template',
              subtitle: 'Choose from pre-defined budget plans',
              isSelected: _selectedMethod == 0,
              onTap: () => setState(() => _selectedMethod = 0),
            ),
            const Divider(),
            _buildMethodOption(
              title: 'Custom Budget',
              subtitle: 'Manual category allocation',
              isSelected: _selectedMethod == 1,
              onTap: () => setState(() => _selectedMethod = 1),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMethodOption({
    required String title,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withOpacity(0.1)
              : AppColors.background,
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.check,
          color: isSelected ? AppColors.primary : Colors.transparent,
        ),
      ),
      title: Text(title, style: AppTextStyles.bodyMedium),
      subtitle: Text(subtitle, style: AppTextStyles.bodySmall),
      onTap: onTap,
    );
  }

  Widget _buildTemplateSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Available Templates', style: AppTextStyles.headlineSmall),
        const SizedBox(height: 8),
        Text('Choose a template that fits your lifestyle',
            style: AppTextStyles.bodySmall),
        const SizedBox(height: 16),
        ..._templates.map((template) => _buildTemplateCard(template)),
      ],
    );
  }

  Widget _buildTemplateCard(BudgetTemplate template) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading:
            const Icon(Icons.account_balance_wallet, color: AppColors.primary),
        title: Text(template.name, style: AppTextStyles.bodyMedium),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(template.description, style: AppTextStyles.bodySmall),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.star, color: Colors.amber, size: 16),
                const SizedBox(width: 4),
                Text('${template.successRate}% Success Rate',
                    style: AppTextStyles.caption),
              ],
            ),
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => _applyTemplate(template),
      ),
    );
  }

  Widget _buildCustomAllocation() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Category Allocation', style: AppTextStyles.headlineSmall),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Total: ${_totalAllocation.toStringAsFixed(1)}%',
                style: AppTextStyles.bodyMedium),
            Text(
              _totalAllocation == 100 ? 'Perfect!' : 'Adjust to 100%',
              style: AppTextStyles.bodySmall.copyWith(
                color: _totalAllocation == 100
                    ? AppColors.success
                    : AppColors.error,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ..._customAllocations.entries
            .map((entry) => _buildAllocationSlider(entry.key, entry.value)),
      ],
    );
  }

  Widget _buildAllocationSlider(String category, double value) {
    final recommended = _recommendedRanges[category];

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(category, style: AppTextStyles.bodyMedium),
                      if (recommended != null)
                        Text(
                          'Recommended: ${recommended['min']}%-${recommended['max']}%',
                          style: AppTextStyles.caption,
                        ),
                    ],
                  ),
                ),
                Text('${value.toStringAsFixed(1)}%',
                    style: AppTextStyles.bodyMedium),
              ],
            ),
            const SizedBox(height: 8),
            Slider(
              value: value,
              onChanged: (newValue) {
                setState(() {
                  _customAllocations[category] = newValue;
                });
              },
              min: 0,
              max: 100,
              divisions: 200,
              label: value.toStringAsFixed(1),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomButton(
              text: widget.isEditing ? 'Update Budget' : 'Create Budget',
              onPressed: _incomeController.text.isNotEmpty ? _saveBudget : null,
              isFullWidth: true,
            ),
            const SizedBox(height: 8),
            if (widget.isEditing)
              OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.onSurface,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Cancel'),
              ),
          ],
        ),
      ),
    );
  }
}

class BudgetTemplate {
  final String name;
  final String description;
  final Map<String, double> allocations;
  final int successRate;

  BudgetTemplate({
    required this.name,
    required this.description,
    required this.allocations,
    required this.successRate,
  });
}
