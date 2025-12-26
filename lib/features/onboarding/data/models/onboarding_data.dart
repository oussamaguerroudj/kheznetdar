class OnboardingData {
  final FamilyProfile familyProfile;
  final FinancialBase financialBase;
  final ExpenseProfile expenseProfile;

  OnboardingData({
    required this.familyProfile,
    required this.financialBase,
    required this.expenseProfile,
  });
}

class FamilyProfile {
  final String maritalStatus;
  final int numberOfDependents;
  final int numberOfChildren;

  FamilyProfile({
    required this.maritalStatus,
    required this.numberOfDependents,
    required this.numberOfChildren,
  });
}

class FinancialBase {
  final double monthlyIncome;
  final String incomeSource;
  final String currency;

  FinancialBase({
    required this.monthlyIncome,
    required this.incomeSource,
    required this.currency,
  });
}

class ExpenseProfile {
  final double monthlyRent;
  final List<SpendingCategory> spendingCategories;
  final List<FinancialGoal> financialGoals;

  ExpenseProfile({
    required this.monthlyRent,
    required this.spendingCategories,
    required this.financialGoals,
  });
}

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
