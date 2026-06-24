import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../core/widgets/app_error_view.dart';
import '../../../../core/widgets/responsive_scaffold.dart';
import '../../../../core/utils/responsive.dart';
import '../controllers/scanner_controller.dart';

class ScannerPage extends GetView<ScannerController> {
  const ScannerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      title: 'Scan Food',
      body: Obx(() {
        if (controller.isPicking.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView(
          padding: Responsive.pagePadding(context),
          children: [
            if (controller.errorMessage.value.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: AppErrorView(
                  message: controller.errorMessage.value,
                  onRetry: controller.errorMessage.value.contains('Permission')
                      ? openAppSettings
                      : null,
                  retryLabel: 'Open Settings',
                ),
              ),
            _ImagePreview(path: controller.imagePath.value),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: controller.openCamera,
              icon: const Icon(Icons.camera_alt),
              label: const Text('Open Camera'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: controller.openGallery,
              icon: const Icon(Icons.photo_library_outlined),
              label: const Text('Select From Gallery'),
            ),
            const SizedBox(height: 24),
            if (controller.imagePath.value != null) ...[
              FilledButton(
                onPressed: controller.analyzeImage,
                child: const Text('Analyze'),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: controller.clearImage,
                child: const Text('Clear Image'),
              ),
            ],
          ],
        );
      }),
    );
  }
}

class _ImagePreview extends StatelessWidget {
  const _ImagePreview({required this.path});

  final String? path;

  @override
  Widget build(BuildContext context) {
    if (path == null) {
      return Container(
        height: 240,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.image_outlined,
              size: 48,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(height: 8),
            Text(
              'No image selected',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.file(
        File(path!),
        height: 280,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }
}
