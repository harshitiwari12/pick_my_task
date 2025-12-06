import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pickmytask_app/core/constants/app_string.dart';
import 'package:pickmytask_app/routes/app_pages.dart';
import 'package:pickmytask_app/routes/app_routes.dart';
import 'modules/homes/home_binding.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const LocationTrackerApp());
}

class LocationTrackerApp extends StatelessWidget {
  const LocationTrackerApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: AppStrings.appTitle,
      debugShowCheckedModeBanner: false,
      initialBinding: HomeBinding(), // ensure home controller available globally
      initialRoute: Routes.HOME,
      getPages: AppPages.pages,
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.indigo,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.indigo,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      themeMode: ThemeMode.system,
    );
  }
}
