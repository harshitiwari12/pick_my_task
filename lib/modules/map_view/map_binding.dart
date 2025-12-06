import 'package:get/get.dart';
import 'package:pickmytask_app/modules/homes/home_controller.dart';
import 'map_controller.dart';

class MapBinding extends Bindings {
  @override
  void dependencies() {
    // Map can use same services & controller
    Get.lazyPut<MapController>(() => MapController(homeController: Get.find<HomeController>()));
  }
}
