// [file name]: create_goal_screen.dart
import 'package:flutter/material.dart';
import 'package:kheznetdar/shared/styles/app_colors.dart';
import 'package:kheznetdar/shared/styles/app_text_styles.dart';
import 'goal_model.dart'; // Import the shared Goal model

class CreateGoalScreen extends StatefulWidget {
  const CreateGoalScreen({super.key});

  @override
  State<CreateGoalScreen> createState() => _CreateGoalScreenState();
}

class _CreateGoalScreenState extends State<CreateGoalScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _targetAmountController = TextEditingController();

  DateTime _selectedDate = DateTime.now().add(const Duration(days: 30));
  Priority _selectedPriority = Priority.medium;
  IconData _selectedIcon = Icons.flag;
  Color _selectedColor = AppColors.primary;

  final List<IconData> _availableIcons = [
    Icons.flag,
    Icons.phone_iphone,
    Icons.laptop,
    Icons.directions_car,
    Icons.beach_access,
    Icons.home,
    Icons.medical_services,
    Icons.school,
    Icons.celebration,
    Icons.sports_esports,
  ];

  final List<Color> _availableColors = [
    AppColors.primary,
    AppColors.secondary,
    AppColors.accent,
    AppColors.success,
    AppColors.info,
    AppColors.warning,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Create New Goal'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: _saveGoal,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Goal Information Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Goal Information',
                          style: AppTextStyles.headlineSmall),
                      const SizedBox(height: 16),

                      // Goal Name
                      TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          labelText: 'Goal Name',
                          hintText: 'e.g., New iPhone, Summer Vacation',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a goal name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Target Amount
                      TextFormField(
                        controller: _targetAmountController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Target Amount (DZD)',
                          hintText: '35000',
                          border: OutlineInputBorder(),
                          prefixText: 'DZD ',
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter target amount';
                          }
                          if (double.tryParse(value) == null) {
                            return 'Please enter a valid number';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Deadline
                      ListTile(
                        leading: const Icon(Icons.calendar_today),
                        title: const Text('Deadline'),
                        subtitle: Text(
                            '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}'),
                        onTap: () => _selectDate(context),
                      ),

                      // Priority
                      ListTile(
                        leading: const Icon(Icons.priority_high),
                        title: const Text('Priority'),
                        subtitle: Text(_selectedPriority.name.toUpperCase()),
                        onTap: () => _showPriorityDialog(),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Icon Selection
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Choose Icon & Color',
                          style: AppTextStyles.bodyLarge),
                      const SizedBox(height: 16),

                      // Icons Grid
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 6,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                        ),
                        itemCount: _availableIcons.length,
                        itemBuilder: (context, index) => InkWell(
                          onTap: () {
                            setState(() {
                              _selectedIcon = _availableIcons[index];
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: _selectedIcon == _availableIcons[index]
                                  ? _selectedColor.withOpacity(0.2)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: _selectedIcon == _availableIcons[index]
                                    ? _selectedColor
                                    : Colors.transparent,
                              ),
                            ),
                            child: Icon(
                              _availableIcons[index],
                              color: _selectedIcon == _availableIcons[index]
                                  ? _selectedColor
                                  : AppColors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Colors Grid
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 6,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                        ),
                        itemCount: _availableColors.length,
                        itemBuilder: (context, index) => InkWell(
                          onTap: () {
                            setState(() {
                              _selectedColor = _availableColors[index];
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: _availableColors[index],
                              shape: BoxShape.circle,
                              border: _selectedColor == _availableColors[index]
                                  ? Border.all(color: Colors.black, width: 2)
                                  : null,
                            ),
                            child: _selectedColor == _availableColors[index]
                                ? const Icon(Icons.check,
                                    color: Colors.white, size: 16)
                                : null,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _showPriorityDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Priority'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: Priority.values.map((priority) {
            return ListTile(
              leading: Icon(Icons.circle, color: _getPriorityColor(priority)),
              title: Text(priority.name.toUpperCase()),
              onTap: () {
                setState(() {
                  _selectedPriority = priority;
                });
                Navigator.pop(context);
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  void _saveGoal() {
    if (_formKey.currentState!.validate()) {
      // Save goal logic here
      final newGoal = Goal(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text,
        targetAmount: double.parse(_targetAmountController.text),
        savedAmount: 0,
        deadline: _selectedDate,
        priority: _selectedPriority,
        icon: _selectedIcon,
        color: _selectedColor,
      );

      // Navigate back with the new goal
      Navigator.pop(context, newGoal);
    }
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

  @override
  void dispose() {
    _nameController.dispose();
    _targetAmountController.dispose();
    super.dispose();
  }
}
