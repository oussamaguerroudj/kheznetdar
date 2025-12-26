// [file name]: goals_overview_screen.dart
import 'package:flutter/material.dart';
import 'package:kheznetdar/shared/styles/app_colors.dart';
import 'package:kheznetdar/shared/styles/app_text_styles.dart';
import 'create_goal_screen.dart';
import 'goal_detail_screen.dart';
import 'goal_model.dart'; // Import the shared Goal model

class GoalsOverviewScreen extends StatefulWidget {
  const GoalsOverviewScreen({super.key});

  @override
  State<GoalsOverviewScreen> createState() => _GoalsOverviewScreenState();
}

class _GoalsOverviewScreenState extends State<GoalsOverviewScreen> {
  final List<Goal> _shortTermGoals = [
    Goal(
      id: '1',
      name: 'New Smartphone',
      targetAmount: 35000,
      savedAmount: 28000,
      deadline: DateTime.now().add(const Duration(days: 45)),
      priority: Priority.medium,
      icon: Icons.phone_iphone,
      color: AppColors.primary,
    ),
    Goal(
      id: '2',
      name: 'Laptop Upgrade',
      targetAmount: 80000,
      savedAmount: 45000,
      deadline: DateTime.now().add(const Duration(days: 90)),
      priority: Priority.high,
      icon: Icons.laptop,
      color: AppColors.secondary,
    ),
  ];

  final List<Goal> _longTermGoals = [
    Goal(
      id: '3',
      name: 'Summer Vacation',
      targetAmount: 120000,
      savedAmount: 75000,
      deadline: DateTime.now().add(const Duration(days: 180)),
      priority: Priority.medium,
      icon: Icons.beach_access,
      color: AppColors.accent,
    ),
    Goal(
      id: '4',
      name: 'New Car',
      targetAmount: 1500000,
      savedAmount: 350000,
      deadline: DateTime.now().add(const Duration(days: 365)),
      priority: Priority.high,
      icon: Icons.directions_car,
      color: AppColors.info,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Savings Goals'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CreateGoalScreen()),
          );
        },
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Total Savings Progress
            _buildTotalSavingsCard(),
            const SizedBox(height: 24),

            // Short Term Goals Section
            _buildGoalsSection('Short Term Goals', _shortTermGoals),
            const SizedBox(height: 24),

            // Long Term Goals Section
            _buildGoalsSection('Long Term Goals', _longTermGoals),
          ],
        ),
      ),
    );
  }

  Widget _buildTotalSavingsCard() {
    double totalTarget = [..._shortTermGoals, ..._longTermGoals]
        .fold(0, (sum, goal) => sum + goal.targetAmount);
    double totalSaved = [..._shortTermGoals, ..._longTermGoals]
        .fold(0, (sum, goal) => sum + goal.savedAmount);
    double progress = totalTarget > 0 ? totalSaved / totalTarget : 0;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text('Total Savings Progress', style: AppTextStyles.headlineSmall),
            const SizedBox(height: 16),
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 120,
                  height: 120,
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 12,
                    backgroundColor: AppColors.surfaceVariant,
                    valueColor:
                        AlwaysStoppedAnimation<Color>(AppColors.primary),
                  ),
                ),
                Column(
                  children: [
                    Text(
                      '${(progress * 100).toStringAsFixed(1)}%',
                      style: AppTextStyles.headlineMedium.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${totalSaved.toInt()} DZD',
                      style: AppTextStyles.bodySmall,
                    ),
                    Text(
                      'of ${totalTarget.toInt()} DZD',
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(
                    'Active Goals',
                    '${_shortTermGoals.length + _longTermGoals.length}',
                    Icons.flag),
                _buildStatItem('Completed', '0', Icons.check_circle),
                _buildStatItem(
                    'Total Saved', '${totalSaved.toInt()} DZD', Icons.savings),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGoalsSection(String title, List<Goal> goals) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(title, style: AppTextStyles.headlineSmall),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '${goals.length} goals',
                style: AppTextStyles.caption.copyWith(color: AppColors.primary),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        goals.isEmpty
            ? _buildEmptyState()
            : GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.8,
                ),
                itemCount: goals.length,
                itemBuilder: (context, index) => _buildGoalCard(goals[index]),
              ),
      ],
    );
  }

  Widget _buildGoalCard(Goal goal) {
    double progress =
        goal.targetAmount > 0 ? goal.savedAmount / goal.targetAmount : 0;
    int daysRemaining = goal.deadline.difference(DateTime.now()).inDays;

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const GoalDetailScreen(),
          ),
        );
      },
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Goal Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: goal.color.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(goal.icon, color: goal.color, size: 20),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      goal.name,
                      style: AppTextStyles.bodyMedium.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Progress Bar
              LinearProgressIndicator(
                value: progress,
                backgroundColor: AppColors.surfaceVariant,
                valueColor: AlwaysStoppedAnimation<Color>(goal.color),
              ),
              const SizedBox(height: 8),

              // Progress Text
              Text(
                '${(progress * 100).toStringAsFixed(0)}%',
                style: AppTextStyles.bodySmall.copyWith(
                  fontWeight: FontWeight.w600,
                  color: goal.color,
                ),
              ),
              const SizedBox(height: 4),

              // Amounts
              Text(
                '${goal.savedAmount.toInt()} DZD / ${goal.targetAmount.toInt()} DZD',
                style: AppTextStyles.caption,
              ),
              const SizedBox(height: 4),

              // Days Remaining
              Row(
                children: [
                  Icon(Icons.calendar_today,
                      size: 12, color: AppColors.onSurfaceVariant),
                  const SizedBox(width: 4),
                  Text(
                    '$daysRemaining days left',
                    style: AppTextStyles.caption
                        .copyWith(color: AppColors.onSurfaceVariant),
                  ),
                ],
              ),

              // Priority Badge
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: _getPriorityColor(goal.priority).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  goal.priority.name.toUpperCase(),
                  style: AppTextStyles.caption.copyWith(
                    color: _getPriorityColor(goal.priority),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: AppColors.primary, size: 20),
        ),
        const SizedBox(height: 4),
        Text(value,
            style:
                AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.w600)),
        Text(label, style: AppTextStyles.caption, textAlign: TextAlign.center),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(Icons.flag, size: 48, color: AppColors.onSurfaceVariant),
          const SizedBox(height: 16),
          Text(
            'No goals yet',
            style: AppTextStyles.bodyLarge
                .copyWith(color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: 8),
          Text(
            'Start by creating your first savings goal!',
            style: AppTextStyles.bodySmall
                .copyWith(color: AppColors.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Color _getPriorityColor(Priority priority) {
    switch (priority) {
      case Priority.low:
        return AppColors.success;
      case Priority.medium:
        return AppColors.warning;
      case Priority.high:
        return AppColors.error;
    }
  }
}
