import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';

import '../../../../core/widgets/app_error_view.dart';
import '../controllers/analysis_controller.dart';

class AnalysisPage extends GetView<AnalysisController> {
  const AnalysisPage({super.key});

  @override
  Widget build(BuildContext context) {
    final imagePath = Get.arguments as String?;
    return Scaffold(
      appBar: AppBar(title: const Text('AI Analysis')),
      body: Obx(() {
        if (controller.errorMessage.value.isNotEmpty) {
          return AppErrorView(
            message: controller.errorMessage.value,
            onRetry: imagePath != null
                ? () => controller.retry(imagePath)
                : () => Get.back(),
          );
        }

        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Analyzing your food',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              ...AnalysisController.steps.asMap().entries.map((entry) {
                final index = entry.key;
                final step = entry.value;
                final isActive = controller.currentStepIndex.value >= index;
                final isCurrent = controller.currentStepIndex.value == index;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Row(
                    children: [
                      AnimatedContainer(
                        duration: 300.ms,
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isActive
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context)
                                  .colorScheme
                                  .surfaceContainerHighest,
                        ),
                        child: Icon(
                          isActive ? Icons.check : Icons.circle,
                          size: 16,
                          color: isActive
                              ? Theme.of(context).colorScheme.onPrimary
                              : Theme.of(context).colorScheme.outline,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          AnalysisController.stepLabels[step]!,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                fontWeight:
                                    isCurrent ? FontWeight.bold : FontWeight.normal,
                                color: isActive
                                    ? Theme.of(context).colorScheme.onSurface
                                    : Theme.of(context)
                                        .colorScheme
                                        .onSurfaceVariant,
                              ),
                        ),
                      ),
                      if (isCurrent && controller.isLoading.value)
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                    ],
                  ).animate().fadeIn(delay: (index * 100).ms),
                );
              }),
            ],
          ),
        );
      }),
    );
  }
}
