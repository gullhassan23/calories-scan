import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../constants/app_constants.dart';
import '../errors/app_exception.dart';

class ImageHelper {
  ImageHelper._();

  static Future<bool> isValidImageFile(String path) async {
    final file = File(path);
    if (!await file.exists()) return false;
    final size = await file.length();
    if (size == 0) return false;
    final ext = p.extension(path).toLowerCase();
    return ['.jpg', '.jpeg', '.png', '.webp', '.heic'].contains(ext);
  }

  static Future<Uint8List> compressForUpload(String path) async {
    if (!await isValidImageFile(path)) {
      throw InvalidImageException();
    }

    final bytes = await File(path).readAsBytes();
    final codec = await ui.instantiateImageCodec(
      bytes,
      targetWidth: AppConstants.maxImageDimension,
      targetHeight: AppConstants.maxImageDimension,
    );
    final frame = await codec.getNextFrame();
    final byteData = await frame.image.toByteData(
      format: ui.ImageByteFormat.png,
    );
    if (byteData == null) {
      throw InvalidImageException('Could not process image.');
    }
    return byteData.buffer.asUint8List();
  }

  static Future<String> persistMealImage(String sourcePath) async {
    final appDir = await getApplicationDocumentsDirectory();
    final mealsDir = Directory(p.join(appDir.path, AppConstants.mealsDir));
    if (!await mealsDir.exists()) {
      await mealsDir.create(recursive: true);
    }

    final ext = p.extension(sourcePath).isEmpty ? '.jpg' : p.extension(sourcePath);
    final fileName = 'meal_${DateTime.now().millisecondsSinceEpoch}$ext';
    final destPath = p.join(mealsDir.path, fileName);
    await File(sourcePath).copy(destPath);
    return destPath;
  }

  static Future<void> deleteImage(String path) async {
    final file = File(path);
    if (await file.exists()) {
      await file.delete();
    }
  }
}
