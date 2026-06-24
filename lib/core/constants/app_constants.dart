class AppConstants {
  AppConstants._();

  static const String appName = 'AI Calorie Scanner';
  static const String appVersion = '1.0.0';
  static const String aboutDescription =
      'Scan food with your camera, identify ingredients with AI, '
      'and calculate accurate nutrition from our local database.';

  static const String themeKey = 'theme_mode';
  static const String mealsDir = 'meals';

  static const int maxImageDimension = 1024;
  static const int jpegQuality = 85;

  static const List<int> presetPortions = [50, 100, 150, 200];
}
