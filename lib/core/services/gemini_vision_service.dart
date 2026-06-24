import 'dart:convert';

import '../../features/scanner/domain/entities/food_analysis_result.dart';
import '../constants/api_constants.dart';
import '../errors/app_exception.dart';
import 'dio_client.dart';

class GeminiVisionService {
  GeminiVisionService(this._dioClient);

  final DioClient _dioClient;

  static const _prompt = '''
Analyze this food image and respond with JSON only. Do not include markdown or nutrition values.

Required JSON schema:
{
  "foodName": "string",
  "ingredients": ["string"],
  "servingSize": "string",
  "weightGrams": number
}

Rules:
- Identify the primary food item visible.
- List visible or likely ingredients.
- Estimate realistic serving size description.
- Estimate total weight in grams as a number.
- If no food is detected, set foodName to "unknown".
''';

  Future<FoodAnalysisResult> analyzeImage(List<int> imageBytes) async {
    if (ApiConstants.geminiApiKey.isEmpty && !ApiConstants.useMockAnalysis) {
      throw ApiKeyMissingException();
    }

    if (ApiConstants.useMockAnalysis) {
      return _mockResult();
    }

    final base64Image = base64Encode(imageBytes);
    final response = await _dioClient.dio.post<Map<String, dynamic>>(
      ApiConstants.generateContentUrl,
      queryParameters: {'key': ApiConstants.geminiApiKey},
      data: {
        'contents': [
          {
            'parts': [
              {'text': _prompt},
              {
                'inline_data': {
                  'mime_type': 'image/png',
                  'data': base64Image,
                },
              },
            ],
          },
        ],
        'generationConfig': {
          'temperature': 0.2,
          'responseMimeType': 'application/json',
        },
      },
    );

    final text = _extractText(response.data);
    if (text == null || text.isEmpty) {
      throw AnalysisFailedException();
    }

    return _parseResult(text);
  }

  String? _extractText(Map<String, dynamic>? data) {
    final candidates = data?['candidates'] as List<dynamic>?;
    if (candidates == null || candidates.isEmpty) return null;
    final content = candidates.first['content'] as Map<String, dynamic>?;
    final parts = content?['parts'] as List<dynamic>?;
    if (parts == null || parts.isEmpty) return null;
    return parts.first['text'] as String?;
  }

  FoodAnalysisResult _parseResult(String jsonText) {
    try {
      final cleaned = jsonText
          .replaceAll('```json', '')
          .replaceAll('```', '')
          .trim();
      final map = jsonDecode(cleaned) as Map<String, dynamic>;
      final foodName = (map['foodName'] as String?)?.trim() ?? '';
      if (foodName.isEmpty || foodName.toLowerCase() == 'unknown') {
        throw AnalysisFailedException('No food detected in the image.');
      }

      final ingredients = (map['ingredients'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .where((e) => e.isNotEmpty)
              .toList() ??
          [];

      final servingSize = (map['servingSize'] as String?)?.trim() ?? '1 serving';
      final weight = _parseWeight(map['weightGrams']);

      return FoodAnalysisResult(
        foodName: foodName,
        ingredients: ingredients,
        servingSize: servingSize,
        weightGrams: weight,
      );
    } catch (e) {
      if (e is AppException) rethrow;
      throw AnalysisFailedException('Could not parse AI response.');
    }
  }

  double _parseWeight(dynamic value) {
    if (value is num) return value.toDouble().clamp(1, 5000);
    if (value is String) {
      final parsed = double.tryParse(value.replaceAll(RegExp(r'[^0-9.]'), ''));
      if (parsed != null) return parsed.clamp(1, 5000);
    }
    return 100;
  }

  FoodAnalysisResult _mockResult() {
    return const FoodAnalysisResult(
      foodName: 'Grilled Chicken Breast',
      ingredients: ['chicken breast', 'olive oil', 'salt', 'pepper'],
      servingSize: '1 medium portion',
      weightGrams: 150,
    );
  }
}
