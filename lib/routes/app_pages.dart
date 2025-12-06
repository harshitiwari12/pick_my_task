import 'dart:collection';
import 'package:get/get.dart';
import 'package:pickmytask_app/modules/homes/home_binding.dart';
import 'package:pickmytask_app/modules/homes/home_view.dart';
import '../modules/history/history_binding.dart';
import '../modules/history/history_view.dart';
import '../modules/map_view/map_binding.dart';
import '../modules/map_view/map_view.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: Routes.HOME,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.HISTORY,
      page: () => HistoryView(),
      binding: HistoryBinding(),
    ),
    GetPage(
      name: Routes.MAP,
      page: () => MapView(),
      binding: MapBinding(),
    ),
  ];
}
