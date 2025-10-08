class AppConstants {
  // App info
  static const String appName = 'ABE Prodigy';
  static const String appVersion = '1.0.0';
  
  // Storage keys
  static const String authTokenKey = 'auth_token';
  static const String userDataKey = 'user_data';
  static const String selectedAddressKey = 'selected_address';
  
  // API
  static const int apiTimeoutSeconds = 30;
  
  // UI
  static const double defaultPadding = 16.0;
  static const double defaultBorderRadius = 16.0;
  static const double cardElevation = 0.0;
  
  // Animation
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  
  // Chart colors (based on Next.js config)
  static const List<int> chartColors = [
    0xFFE65100, // chart-1: Orange primary
    0xFF737373, // chart-2: Gray
    0xFFBF360C, // chart-3: Dark orange
    0xFF8D6E63, // chart-4: Brown
    0xFFFF6F00, // chart-5: Light orange
  ];
}

