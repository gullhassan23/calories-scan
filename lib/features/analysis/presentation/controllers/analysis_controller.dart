import 'package:get/get.dart';

import '../../../../core/services/dio_client.dart';
import '../../domain/entities/analysis_session.dart';
import '../../domain/usecases/analyze_food_usecase.dart';
import '../../../../routes/app_routes.dart';

enum AnalysisStep {
  uploading,
  detecting,
  identifying,
  estimating,
  calculating,
}

class AnalysisController extends GetxController {
  AnalysisController(this._analyzeFoodUseCase, this._dioClient);

  final AnalyzeFoodUseCase _analyzeFoodUseCase;
  final DioClient _dioClient;

  final RxInt currentStepIndex = 0.obs;
  final RxBool isLoading = true.obs;
  final RxString errorMessage = ''.obs;
  final Rxn<AnalysisSession> session = Rxn<AnalysisSession>();

  static const steps = [
    AnalysisStep.uploading,
    AnalysisStep.detecting,
    AnalysisStep.identifying,
    AnalysisStep.estimating,
    AnalysisStep.calculating,
  ];

  static const stepLabels = {
    AnalysisStep.uploading: 'Uploading image',
    AnalysisStep.detecting: 'Detecting food',
    AnalysisStep.identifying: 'Identifying ingredients',
    AnalysisStep.estimating: 'Estimating portion size',
    AnalysisStep.calculating: 'Calculating nutrition',
  };

  @override
  void onInit() {
    super.onInit();
    final imagePath = Get.arguments as String?;
    if (imagePath != null) {
      startAnalysis(imagePath);
    } else {
      errorMessage.value = 'No image provided.';
      isLoading.value = false;
    }
  }

  Future<void> startAnalysis(String imagePath) async {
    isLoading.value = true;
    errorMessage.value = '';
    currentStepIndex.value = 0;

    try {
      for (var i = 0; i < steps.length - 1; i++) {
        currentStepIndex.value = i;
        await Future<void>.delayed(const Duration(milliseconds: 700));
      }

      final result = await _analyzeFoodUseCase(imagePath);
      currentStepIndex.value = steps.length - 1;
      session.value = result;

      await Future<void>.delayed(const Duration(milliseconds: 500));
      Get.offNamed(AppRoutes.nutritionResult, arguments: result);
    } catch (e) {
      errorMessage.value = _dioClient.mapError(e).message;
    } finally {
      isLoading.value = false;
    }
  }

  void retry(String imagePath) => startAnalysis(imagePath);
}
