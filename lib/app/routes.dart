import 'package:flutter/material.dart';
import 'package:kheznetdar/features/auth/presentation/screens/splash_screen.dart';
import 'package:kheznetdar/features/auth/presentation/screens/welcome_screen.dart';
import 'package:kheznetdar/features/auth/presentation/screens/login_screen.dart';
import 'package:kheznetdar/features/auth/presentation/screens/registration_screen.dart';
import 'package:kheznetdar/features/onboarding/presentation/screens/family_profile_screen.dart';
import 'package:kheznetdar/features/onboarding/presentation/screens/financial_base_screen.dart';
import 'package:kheznetdar/features/onboarding/presentation/screens/expense_profile_screen.dart';
import 'package:kheznetdar/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:kheznetdar/features/profile/presentation/screens/profile_screen.dart';
import 'package:kheznetdar/features/settings/presentation/screens/settings_screen.dart';
import 'package:kheznetdar/features/profile/presentation/screens/edit_profile_screen.dart';

// Import module screens - USING PREFIXES TO AVOID CONFLICTS
import 'package:kheznetdar/modules/analytics/analytics_screen.dart';
import 'package:kheznetdar/modules/analytics/insights_screen.dart';

// Use prefixes for budget imports to avoid any conflicts
import 'package:kheznetdar/modules/budget/budget_overview_screen.dart'
    as budget_overview;
import 'package:kheznetdar/modules/budget/create_budget_screen.dart'
    as create_budget;
import 'package:kheznetdar/modules/budget/budget_templates_screen.dart'
    as budget_templates;

import 'package:kheznetdar/modules/savings/goals_overview_screen.dart';
import 'package:kheznetdar/modules/savings/create_goal_screen.dart';
import 'package:kheznetdar/modules/savings/goal_detail_screen.dart';
import 'package:kheznetdar/modules/transactions/add_transaction_screen.dart';
import 'package:kheznetdar/modules/transactions/transaction_history_screen.dart';
import 'package:kheznetdar/modules/transactions/transaction_detail_screen.dart';

class Routes {
  // Auth Routes
  static const String splash = '/splash';
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String registration = '/registration';

  // Onboarding Routes
  static const String familyProfile = '/onboarding/family';
  static const String financialBase = '/onboarding/financial';
  static const String expenseProfile = '/onboarding/expense';

  // Main App Routes
  static const String dashboard = '/dashboard';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String editProfile = '/settings/edit-profile';

  // Budget Module Routes
  static const String budgetOverview = '/budget';
  static const String createBudget = '/budget/create';
  static const String budgetTemplates = '/budget/templates';

  // Transaction Module Routes
  static const String addTransaction = '/transactions/add';
  static const String transactionHistory = '/transactions';
  static const String transactionDetail = '/transactions/detail';

  // Savings Module Routes
  static const String goalsOverview = '/goals';
  static const String createGoal = '/goals/create';
  static const String goalDetail = '/goals/detail';

  // Analytics Module Routes
  static const String analytics = '/analytics';
  static const String insights = '/insights';

  // Route generator method
  static Route<dynamic> generateRoute(RouteSettings settings) {
    // Use if-else instead of switch to avoid constant pattern error
    if (settings.name == splash) {
      return MaterialPageRoute(builder: (_) => const SplashScreen());
    } else if (settings.name == welcome) {
      return MaterialPageRoute(builder: (_) => const WelcomeScreen());
    } else if (settings.name == login) {
      return MaterialPageRoute(builder: (_) => const LoginScreen());
    } else if (settings.name == registration) {
      return MaterialPageRoute(builder: (_) => const RegistrationScreen());
    } else if (settings.name == familyProfile) {
      return MaterialPageRoute(builder: (_) => const FamilyProfileScreen());
    } else if (settings.name == financialBase) {
      return MaterialPageRoute(builder: (_) => const FinancialBaseScreen());
    } else if (settings.name == expenseProfile) {
      return MaterialPageRoute(builder: (_) => const ExpenseProfileScreen());
    } else if (settings.name == dashboard) {
      return MaterialPageRoute(builder: (_) => const DashboardScreen());
    } else if (settings.name == profile) {
      return MaterialPageRoute(builder: (_) => const ProfileScreen());
    } else if (settings.name == settings) {
      return MaterialPageRoute(builder: (_) => const SettingsScreen());
    } else if (settings.name == editProfile) {
      return MaterialPageRoute(builder: (_) => const EditProfileScreen());
    } else if (settings.name == budgetOverview) {
      return MaterialPageRoute(
          builder: (_) => const budget_overview.BudgetOverviewScreen());
    } else if (settings.name == createBudget) {
      return MaterialPageRoute(
          builder: (_) => const create_budget.CreateBudgetScreen());
    } else if (settings.name == budgetTemplates) {
      return MaterialPageRoute(
          builder: (_) => const budget_templates.BudgetTemplatesScreen());
    } else if (settings.name == addTransaction) {
      return MaterialPageRoute(builder: (_) => const AddTransactionScreen());
    } else if (settings.name == transactionHistory) {
      return MaterialPageRoute(
          builder: (_) => const TransactionHistoryScreen());
    } else if (settings.name == transactionDetail) {
      return MaterialPageRoute(builder: (_) => const TransactionDetailScreen());
    } else if (settings.name == goalsOverview) {
      return MaterialPageRoute(builder: (_) => const GoalsOverviewScreen());
    } else if (settings.name == createGoal) {
      return MaterialPageRoute(builder: (_) => const CreateGoalScreen());
    } else if (settings.name == goalDetail) {
      return MaterialPageRoute(builder: (_) => const GoalDetailScreen());
    } else if (settings.name == analytics) {
      return MaterialPageRoute(builder: (_) => const AnalyticsScreen());
    } else if (settings.name == insights) {
      return MaterialPageRoute(builder: (_) => const InsightsScreen());
    } else {
      // Default route for undefined routes
      return MaterialPageRoute(
        builder: (_) => Scaffold(
          body: Center(
            child: Text('No route defined for ${settings.name}'),
          ),
        ),
      );
    }
  }
}
