class AppConstants {
  // Storage keys
  static const String accessToken = 'access_token';
  static const String refreshToken = 'refresh_token';
  static const String userProfile = 'user_profile';
  static const String isFirstTime = 'is_first_time';
  
  // Navigation routes
  static const String loginRoute = '/login';
  static const String signupRoute = '/signup';
  static const String dashboardRoute = '/dashboard';
  static const String journalRoute = '/journal';
  static const String progressRoute = '/progress';
  static const String planDetailRoute = '/plan-detail';
  
  // Gender options
  static const List<String> genders = ['male', 'female', 'other'];
  
  // Primary goal options (matching backend)
  static const List<String> primaryGoals = [
    'Weight Loss',
    'Muscle Gain',
    'Stress Reduction',
    'General Fitness',
    'Mental Wellness'
  ];
  
  // Stress level scale
  static const int minStressLevel = 1;
  static const int maxStressLevel = 10;
  
  // GAD-7 score range
  static const int minGad7Score = 0;
  static const int maxGad7Score = 21;
}
