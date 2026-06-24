import 'package:get/get.dart';

import '../../core/widgets/main_shell.dart';

class MainShellBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(MainShellController.new, fenix: true);
  }
}
