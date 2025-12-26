class AppConstants {
  static const String appName = 'KheznetDar';
  static const String appVersion = '1.0.0';

  // Storage Keys
  static const String authTokenKey = 'auth_token';
  static const String userDataKey = 'user_data';
  static const String onboardingCompletedKey = 'onboarding_completed';
  static const String familyProfileKey = 'family_profile';
  static const String financialBaseKey = 'financial_base';
  static const String expenseProfileKey = 'expense_profile';

  // API Endpoints (to be defined)
  static const String baseUrl = 'https://api.kheznetdar.com';

  // Default Values
  static const String defaultCurrency = 'DZD';
  static const List<String> supportedCurrencies = ['DZD', 'USD', 'EUR'];
}

class AppRoutes {
  static const String splash = '/';
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String register = '/register';
  static const String familyProfile = '/family-profile';
  static const String financialBase = '/financial-base';
  static const String expenseProfile = '/expense-profile';
  static const String dashboard = '/dashboard';
}
