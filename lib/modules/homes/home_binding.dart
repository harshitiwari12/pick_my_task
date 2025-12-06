import 'package:get/get.dart';
import 'package:pickmytask_app/modules/homes/home_controller.dart';
import '../../data/services/geocoding_service.dart';
import '../../data/services/location_service.dart';
import '../../data/services/permission_service.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LocationService>(() => LocationService());
    Get.lazyPut<GeocodingService>(() => GeocodingService());
    Get.lazyPut<PermissionService>(() => PermissionService());
    Get.lazyPut<HomeController>(() => HomeController(
      locationService: Get.find<LocationService>(),
      geocodingService: Get.find<GeocodingService>(),
      permissionService: Get.find<PermissionService>(),
    ));
  }
}
