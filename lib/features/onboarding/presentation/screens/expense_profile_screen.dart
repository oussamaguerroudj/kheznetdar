import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart'; // ADD THIS IMPORT
import 'package:kheznetdar/app/routes.dart';
import 'package:kheznetdar/shared/styles/app_colors.dart';
import 'package:kheznetdar/shared/styles/app_text_styles.dart';
import 'package:kheznetdar/shared/widgets/custom_button.dart';
import 'package:kheznetdar/shared/widgets/custom_text_field.dart';

// Simple enum definitions right in the file (temporary solution)
enum SpendingCategory {
  housing,
  transportation,
  food,
  healthcare,
  education,
  entertainment,
  savings,
  debt,
  utilities,
  other,
}

enum FinancialGoal {
  saveMore,
  reduceDebt,
  invest,
  emergencyFund,
  retirement,
  education,
  travel,
  other,
}

class ExpenseProfileScreen extends StatefulWidget {
  const ExpenseProfileScreen({super.key});

  @override
  State<ExpenseProfileScreen> createState() => _ExpenseProfileScreenState();
}

class _ExpenseProfileScreenState extends State<ExpenseProfileScreen> {
  final _rentController = TextEditingController();
  final List<SpendingCategory> _selectedCategories = [];
  final List<FinancialGoal> _selectedGoals = [];
  bool _isLoading = false; // ADD THIS

  String _getCategoryText(SpendingCategory category) {
    switch (category) {
      case SpendingCategory.housing:
        return 'Housing';
      case SpendingCategory.transportation:
        return 'Transportation';
      case SpendingCategory.food:
        return 'Food';
      case SpendingCategory.healthcare:
        return 'Healthcare';
      case SpendingCategory.education:
        return 'Education';
      case SpendingCategory.entertainment:
        return 'Entertainment';
      case SpendingCategory.savings:
        return 'Savings';
      case SpendingCategory.debt:
        return 'Debt';
      case SpendingCategory.utilities:
        return 'Utilities';
      case SpendingCategory.other:
        return 'Other';
    }
  }

  String _getGoalText(FinancialGoal goal) {
    switch (goal) {
      case FinancialGoal.saveMore:
        return 'Save More';
      case FinancialGoal.reduceDebt:
        return 'Reduce Debt';
      case FinancialGoal.invest:
        return 'Invest';
      case FinancialGoal.emergencyFund:
        return 'Emergency Fund';
      case FinancialGoal.retirement:
        return 'Retirement';
      case FinancialGoal.education:
        return 'Education';
      case FinancialGoal.travel:
        return 'Travel';
      case FinancialGoal.other:
        return 'Other';
    }
  }

  void _toggleCategory(SpendingCategory category) {
    setState(() {
      if (_selectedCategories.contains(category)) {
        _selectedCategories.remove(category);
      } else {
        _selectedCategories.add(category);
      }
    });
  }

  void _toggleGoal(FinancialGoal goal) {
    setState(() {
      if (_selectedGoals.contains(goal)) {
        _selectedGoals.remove(goal);
      } else {
        _selectedGoals.add(goal);
      }
    });
  }

  // UPDATE THIS METHOD
  Future<void> _completeOnboarding() async {
    if (!_isFormValid) return;

    setState(() => _isLoading = true);

    // Simulate some processing time
    await Future.delayed(const Duration(seconds: 1));

    // Save onboarding completion and login state
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('hasCompletedOnboarding', true);
    await prefs.setBool('isLoggedIn', true); // Now mark as logged in

    setState(() => _isLoading = false);

    // Navigate to dashboard
    if (mounted) {
      Navigator.pushReplacementNamed(context, Routes.dashboard);
    }
  }

  bool get _isFormValid {
    return _rentController.text.isNotEmpty &&
        double.tryParse(_rentController.text) != null &&
        _selectedCategories.isNotEmpty &&
        _selectedGoals.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense Profile'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Progress Indicator
              LinearProgressIndicator(
                value: 1.0,
                backgroundColor: AppColors.background,
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              const SizedBox(height: 32),
              // Header
              Text(
                'Your Spending & Goals',
                style: AppTextStyles.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                'Tell us about your expenses and financial objectives',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 32),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Monthly Rent/Mortgage
                      CustomTextField(
                        controller: _rentController,
                        label: 'Monthly Rent or Mortgage',
                        hintText: 'Enter amount',
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 24),
                      // Spending Categories
                      Text(
                        'Common Spending Categories',
                        style: AppTextStyles.bodyLarge.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Select categories that apply to your spending',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: SpendingCategory.values.map((category) {
                          final isSelected =
                              _selectedCategories.contains(category);
                          return FilterChip(
                            label: Text(_getCategoryText(category)),
                            selected: isSelected,
                            onSelected: (selected) => _toggleCategory(category),
                            selectedColor: AppColors.primary,
                            checkmarkColor: Colors.white,
                            labelStyle: AppTextStyles.bodyMedium.copyWith(
                              color: isSelected
                                  ? Colors.white
                                  : AppColors.onSurface,
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 24),
                      // Financial Goals
                      Text(
                        'Financial Goals',
                        style: AppTextStyles.bodyLarge.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'What are your main financial objectives?',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: FinancialGoal.values.map((goal) {
                          final isSelected = _selectedGoals.contains(goal);
                          return FilterChip(
                            label: Text(_getGoalText(goal)),
                            selected: isSelected,
                            onSelected: (selected) => _toggleGoal(goal),
                            selectedColor: AppColors.secondary,
                            checkmarkColor: Colors.white,
                            labelStyle: AppTextStyles.bodyMedium.copyWith(
                              color: isSelected
                                  ? Colors.white
                                  : AppColors.onSurface,
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
              // Complete Button - UPDATE THIS
              CustomButton(
                text: 'Complete Setup',
                onPressed:
                    _isFormValid && !_isLoading ? _completeOnboarding : null,
                isFullWidth: true,
                isLoading: _isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _rentController.dispose();
    super.dispose();
  }
}
