// [file name]: goal_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:kheznetdar/shared/styles/app_colors.dart';
import 'package:kheznetdar/shared/styles/app_text_styles.dart';
import 'goal_model.dart'; // Import the shared Goal model

class GoalDetailScreen extends StatefulWidget {
  const GoalDetailScreen({super.key});

  @override
  State<GoalDetailScreen> createState() => _GoalDetailScreenState();
}

class _GoalDetailScreenState extends State<GoalDetailScreen> {
  // You'll need to get the goal data from somewhere else
  // For now, I'll create a mock goal. You should replace this with your actual data source
  Goal get _goal {
    // This is temporary - you should get the goal from a controller, provider, or parameters
    return Goal(
      id: '1',
      name: 'New Smartphone',
      targetAmount: 35000,
      savedAmount: 28000,
      deadline: DateTime.now().add(const Duration(days: 45)),
      priority: Priority.medium,
      icon: Icons.phone_iphone,
      color: AppColors.primary,
    );
  }

  @override
  Widget build(BuildContext context) {
    double progress =
        _goal.targetAmount > 0 ? _goal.savedAmount / _goal.targetAmount : 0;
    int daysRemaining = _goal.deadline.difference(DateTime.now()).inDays;
    double amountNeeded = _goal.targetAmount - _goal.savedAmount;
    double dailySavingsNeeded =
        daysRemaining > 0 ? amountNeeded / daysRemaining : 0;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(_goal.name),
        backgroundColor: _goal.color,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Progress Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 150,
                          height: 150,
                          child: CircularProgressIndicator(
                            value: progress,
                            strokeWidth: 12,
                            backgroundColor: AppColors.surfaceVariant,
                            valueColor:
                                AlwaysStoppedAnimation<Color>(_goal.color),
                          ),
                        ),
                        Column(
                          children: [
                            Text(
                              '${(progress * 100).toStringAsFixed(1)}%',
                              style: AppTextStyles.headlineLarge.copyWith(
                                color: _goal.color,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${_goal.savedAmount.toInt()} DZD',
                              style: AppTextStyles.bodyMedium,
                            ),
                            Text(
                              'of ${_goal.targetAmount.toInt()} DZD',
                              style: AppTextStyles.caption,
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Stats Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildDetailStat('Days Left', '$daysRemaining',
                            Icons.calendar_today),
                        _buildDetailStat('Amount Needed',
                            '${amountNeeded.toInt()} DZD', Icons.savings),
                        _buildDetailStat(
                            'Daily Save',
                            '${dailySavingsNeeded.toInt()} DZD',
                            Icons.trending_up),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Add Contribution Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _addContribution,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _goal.color,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                icon: const Icon(Icons.add),
                label: const Text('Add Contribution'),
              ),
            ),
            const SizedBox(height: 16),

            // Contribution History
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Contribution History',
                        style: AppTextStyles.headlineSmall),
                    const SizedBox(height: 16),
                    _buildContributionHistory(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailStat(String label, String value, IconData icon) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: _goal.color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: _goal.color, size: 20),
        ),
        const SizedBox(height: 8),
        Text(value,
            style:
                AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.w600)),
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }

  Widget _buildContributionHistory() {
    // Mock contribution data - replace with actual data
    final contributions = [
      {'date': '2024-01-15', 'amount': 5000, 'type': 'Manual'},
      {'date': '2024-01-08', 'amount': 10000, 'type': 'Auto-save'},
      {'date': '2024-01-01', 'amount': 8000, 'type': 'Manual'},
    ];

    if (contributions.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(Icons.history, size: 48, color: AppColors.onSurfaceVariant),
            const SizedBox(height: 8),
            Text(
              'No contributions yet',
              style: AppTextStyles.bodyMedium
                  .copyWith(color: AppColors.onSurfaceVariant),
            ),
          ],
        ),
      );
    }

    return Column(
      children: contributions
          .map((contribution) => ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _goal.color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    contribution['type'] == 'Auto-save'
                        ? Icons.autorenew
                        : Icons.savings,
                    color: _goal.color,
                    size: 16,
                  ),
                ),
                title: Text('${contribution['amount']} DZD'),
                // FIXED: Convert Object to String explicitly
                subtitle: Text(contribution['date'].toString()),
                trailing: Text(
                  // FIXED: Convert Object to String explicitly
                  contribution['type'].toString(),
                  style: AppTextStyles.caption
                      .copyWith(color: AppColors.onSurfaceVariant),
                ),
              ))
          .toList(),
    );
  }

  void _addContribution() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Contribution'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Amount (DZD)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              items: const [
                DropdownMenuItem(
                    value: 'Manual', child: Text('Manual Contribution')),
                DropdownMenuItem(value: 'Auto-save', child: Text('Auto-save')),
              ],
              onChanged: (value) {},
              decoration: const InputDecoration(
                labelText: 'Contribution Type',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
