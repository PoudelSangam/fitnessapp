class ApiConstants {
  // Replace with your actual backend URL
  // For local development, use: 'http://10.0.2.2:8000/api' for Android emulator
  // or 'http://localhost:8000/api' for iOS simulator
  static const String baseUrl = 'http://10.0.2.2:8000';
  
  // Auth endpoints
  static const String signupEndpoint = '/signup/';
  static const String loginEndpoint = '/login/';
  static const String refreshTokenEndpoint = '/token/refresh/';
  
  // Wellness endpoints
  static const String wellnessPlansEndpoint = '/wellness/plans/';
  static const String activitiesEndpoint = '/wellness/activities/';
  static const String journalEndpoint = '/wellness/journal/';
  static const String progressEndpoint = '/wellness/progress/';
  
  // Headers
  static const String contentType = 'application/json';
  static const String authorization = 'Authorization';
  static const String bearer = 'Bearer';
}
