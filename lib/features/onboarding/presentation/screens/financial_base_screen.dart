import 'package:flutter/material.dart';
import 'package:kheznetdar/app/routes.dart';
import 'package:kheznetdar/shared/styles/app_colors.dart';
import 'package:kheznetdar/shared/styles/app_text_styles.dart';
import 'package:kheznetdar/shared/widgets/custom_button.dart';
import 'package:kheznetdar/shared/widgets/custom_text_field.dart';

class FinancialBaseScreen extends StatefulWidget {
  const FinancialBaseScreen({super.key});

  @override
  State<FinancialBaseScreen> createState() => _FinancialBaseScreenState();
}

class _FinancialBaseScreenState extends State<FinancialBaseScreen> {
  final _incomeController = TextEditingController();
  String _incomeSource = 'Salary';
  String _currency = 'DZD';

  final List<String> _incomeSources = [
    'Salary',
    'Business',
    'Freelance',
    'Investment',
    'Pension',
    'Other'
  ];

  final List<String> _currencies = ['DZD', 'USD', 'EUR'];

  void _continueToNext() {
    Navigator.pushNamed(context, Routes.expenseProfile);
  }

  bool get _isFormValid {
    return _incomeController.text.isNotEmpty &&
        double.tryParse(_incomeController.text) != null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Financial Base'),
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
                value: 0.66,
                backgroundColor: AppColors.background,
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              const SizedBox(height: 32),
              // Header
              Text(
                'Your Financial Situation',
                style: AppTextStyles.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                'Help us understand your income sources',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 32),
              // Monthly Income
              CustomTextField(
                controller: _incomeController,
                label: 'Total Monthly Income',
                hintText: 'Enter amount',
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 24),
              // Income Source
              Text(
                'Primary Income Source',
                style: AppTextStyles.bodyLarge.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _incomeSource,
                items: _incomeSources.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _incomeSource = newValue!;
                  });
                },
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Currency Selection
              Text(
                'Currency',
                style: AppTextStyles.bodyLarge.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _currency,
                items: _currencies.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _currency = newValue!;
                  });
                },
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
              const Spacer(),
              // Continue Button
              CustomButton(
                text: 'Continue',
                onPressed: _isFormValid ? _continueToNext : null,
                isFullWidth: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _incomeController.dispose();
    super.dispose();
  }
}
