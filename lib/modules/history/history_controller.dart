import 'package:get/get.dart';
import 'package:pickmytask_app/modules/homes/home_controller.dart';
import '../../data/models/location_model.dart';

class HistoryController extends GetxController {
  final HomeController homeController;

  HistoryController({required this.homeController});

  RxList<LocationModel> get history => homeController.history;

  void clearAll() {
    homeController.clearHistory();
  }
}
