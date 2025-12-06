import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pickmytask_app/core/constants/app_string.dart';
import 'package:pickmytask_app/widget/location_tile.dart';
import 'package:pickmytask_app/widget/permission_card.dart';
import 'home_controller.dart';
import '../../routes/app_routes.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);

  Widget _buildTopCard() {
    return Card(
      margin: const EdgeInsets.all(12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Obx(() {
          final loc = controller.currentLocation.value;
          final addr = controller.currentAddress.value;
          final perm = controller.permission.value;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Permission status tile - Wrapped to prevent overflow
              SizedBox(
                width: double.infinity,
                child: PermissionCard(
                  permissionModel: perm,
                  onRequest: controller.requestPermission,
                ),
              ),

              const SizedBox(height: 14),
              const Text(
                'Current Location',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 8),

              loc != null
                  ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Lat: ${loc.latitude.toStringAsFixed(6)}'),
                  Text('Lng: ${loc.longitude.toStringAsFixed(6)}'),
                  const SizedBox(height: 6),
                  Text('Address: ${addr?.fullAddress ?? ''}'),
                  const SizedBox(height: 6),
                  Text(
                    '${AppStrings.lastUpdated}: ${controller.formattedTimestamp}',
                  ),
                ],
              )
                  : const Text('No location yet.'),

              const SizedBox(height: 14),

              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: controller.fetchCurrentLocation,
                      //icon: const Icon(Icons.my_location, size: 18),
                      label: const Text('Fetch'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),

                  /// Start / Stop Button
                  Expanded(
                    child: Obx(
                          () => ElevatedButton.icon(
                        onPressed: controller.isTracking.value
                            ? controller.stopTracking
                            : controller.startTracking,
                        icon: Icon(
                          controller.isTracking.value
                              ? Icons.pause
                              : Icons.play_arrow,
                          size: 18,
                        ),
                        label: Text(
                          controller.isTracking.value ? 'Stop' : 'Start',
                        ),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),

                  /// Map Button
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => Get.toNamed(Routes.MAP),
                      //icon: const Icon(Icons.map, size: 18),
                      label: const Text('Map'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),

              //-----------------------------------------------
            ],
          );
        }),
      ),
    );
  }

  Widget _buildHistoryPreview() {
    return Obx(() {
      final list = controller.history;
      if (list.isEmpty) {
        return const Padding(
          padding: EdgeInsets.all(12),
          child: Text('No history yet. Move around or hit Fetch Now.'),
        );
      }

      final preview = list.take(3).toList();

      return Column(
        children: preview.map((loc) => LocationTile(location: loc)).toList(),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.appTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: () => Get.toNamed(Routes.HISTORY),
            tooltip: AppStrings.historyTitle,
          ),
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: () {
              Get.changeThemeMode(
                  Get.isDarkMode ? ThemeMode.light : ThemeMode.dark);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildTopCard(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: _buildHistoryPreview(),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () => Get.toNamed(Routes.HISTORY),
              icon: const Icon(Icons.history),
              label: const Text('Open Full History'),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}