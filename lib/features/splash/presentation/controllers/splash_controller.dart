import 'package:get/get.dart';

import '../../../../routes/app_routes.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    _init();
  }

  Future<void> _init() async {
    await Future<void>.delayed(const Duration(milliseconds: 1800));
    Get.offAllNamed(AppRoutes.main);
  }
}
