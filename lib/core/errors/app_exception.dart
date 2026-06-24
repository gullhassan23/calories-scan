class AppException implements Exception {
  AppException(this.message, {this.code});

  final String message;
  final String? code;

  @override
  String toString() => message;
}

class ApiKeyMissingException extends AppException {
  ApiKeyMissingException()
      : super(
          'Gemini API key is not configured. Add your key in api_constants.dart.',
          code: 'api_key_missing',
        );
}

class FoodNotFoundException extends AppException {
  FoodNotFoundException(String foodName)
      : super(
          'Nutrition data not found for "$foodName". Try scanning again or adjust portion.',
          code: 'food_not_found',
        );
}

class InvalidImageException extends AppException {
  InvalidImageException([String? detail])
      : super(
          detail ?? 'Invalid or unsupported image. Please select a food photo.',
          code: 'invalid_image',
        );
}

class PermissionDeniedException extends AppException {
  PermissionDeniedException(String permission)
      : super(
          '$permission permission denied. Enable it in device settings.',
          code: 'permission_denied',
        );
}

class NetworkException extends AppException {
  NetworkException([String? detail])
      : super(
          detail ?? 'Network error. Check your connection and try again.',
          code: 'network_error',
        );
}

class AnalysisFailedException extends AppException {
  AnalysisFailedException([String? detail])
      : super(
          detail ?? 'Could not analyze the image. Ensure it shows food clearly.',
          code: 'analysis_failed',
        );
}
