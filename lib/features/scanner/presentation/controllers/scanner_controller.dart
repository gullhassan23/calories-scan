import 'dart:io';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/utils/image_helper.dart';
import '../../../../routes/app_routes.dart';

class ScannerController extends GetxController {
  final ImagePicker _picker = ImagePicker();

  final RxnString imagePath = RxnString();
  final RxBool isPicking = false.obs;
  final RxString errorMessage = ''.obs;

  Future<void> openCamera() => _pickImage(ImageSource.camera);

  Future<void> openGallery() => _pickImage(ImageSource.gallery);

  Future<void> _pickImage(ImageSource source) async {
    errorMessage.value = '';
    isPicking.value = true;
    try {
      final granted = await _ensurePermission(source);
      if (!granted) {
        errorMessage.value = 'Permission denied. Enable it in settings.';
        return;
      }

      final file = await _picker.pickImage(
        source: source,
        imageQuality: 90,
      );
      if (file == null) return;

      if (!await ImageHelper.isValidImageFile(file.path)) {
        throw InvalidImageException();
      }

      imagePath.value = file.path;
    } on AppException catch (e) {
      errorMessage.value = e.message;
    } catch (_) {
      errorMessage.value = 'Failed to pick image.';
    } finally {
      isPicking.value = false;
    }
  }

  Future<bool> _ensurePermission(ImageSource source) async {
    if (source == ImageSource.camera) {
      final status = await Permission.camera.request();
      return status.isGranted;
    }
    if (Platform.isAndroid) {
      final photos = await Permission.photos.request();
      if (photos.isGranted) return true;
      final storage = await Permission.storage.request();
      return storage.isGranted;
    }
    final photos = await Permission.photos.request();
    return photos.isGranted;
  }

  void clearImage() {
    imagePath.value = null;
    errorMessage.value = '';
  }

  void analyzeImage() {
    final path = imagePath.value;
    if (path == null) {
      errorMessage.value = 'Select an image first.';
      return;
    }
    Get.toNamed(AppRoutes.analysis, arguments: path);
  }
}
