import 'package:get/get.dart';
import 'package:pickmytask_app/modules/history/history_controller.dart';

import '../homes/home_controller.dart';

class HistoryBinding extends Bindings {
  @override
  void dependencies() {
    // Reuse HomeController to access history stored in memory
    Get.lazyPut<HistoryController>(() => HistoryController(homeController: Get.find<HomeController>()));
  }
}
