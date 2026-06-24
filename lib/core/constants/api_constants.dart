import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  ApiConstants._();

  static String get geminiApiKey =>
      dotenv.env['GEMINI_API_KEY'] ?? '';

  static const String geminiModel = 'gemini-2.0-flash';

  static const String geminiBaseUrl =
      'https://generativelanguage.googleapis.com/v1beta/models';

  static String get generateContentUrl =>
      '$geminiBaseUrl/$geminiModel:generateContent';

  static const bool useMockAnalysis = false;

  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 60);
}