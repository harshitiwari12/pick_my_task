import 'dart:async';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:pickmytask_app/modules/homes/home_controller.dart';

class MapController extends GetxController {
  final HomeController homeController;

  MapController({required this.homeController});

  final Rxn<GoogleMapController> mapController = Rxn<GoogleMapController>();
  final RxSet<Marker> markers = <Marker>{}.obs;
  final RxList<LatLng> polylinePoints = <LatLng>[].obs;

  void onMapCreated(GoogleMapController controller) async {
    mapController.value = controller;

    // Sync markers + polyline
    _syncFromHome();

    // 👇 MOVE CAMERA TO CURRENT LOCATION
    final current = homeController.currentLocation.value;
    if (current != null) {
      final pos = LatLng(current.latitude, current.longitude);
      await Future.delayed(const Duration(milliseconds: 300)); // ensure map is ready

      mapController.value?.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(target: pos, zoom: 16),
        ),
      );
    }
  }

  void _syncFromHome() {
    final current = homeController.currentLocation.value;
    final hist = homeController.history;

    markers.clear();
    polylinePoints.clear();

    if (current != null) {
      markers.add(
        Marker(
          markerId: const MarkerId('current'),
          position: LatLng(current.latitude, current.longitude),
          infoWindow: InfoWindow(
            title: 'You are here',
            snippet: homeController.currentAddress.value?.fullAddress ?? '',
          ),
        ),
      );
    }

    for (var i = 0; i < hist.length; i++) {
      markers.add(
        Marker(
          markerId: MarkerId('h_$i'),
          position: LatLng(hist[i].latitude, hist[i].longitude),
          infoWindow: InfoWindow(
            title: 'Visited',
            snippet: hist[i].timestamp.toLocal().toString(),
          ),
        ),
      );
      polylinePoints.add(
        LatLng(hist[i].latitude, hist[i].longitude),
      );
    }

    markers.refresh();
    polylinePoints.refresh();
  }

  void refresh() {
    _syncFromHome();

    final current = homeController.currentLocation.value;
    if (current != null) {
      final pos = LatLng(current.latitude, current.longitude);
      mapController.value?.animateCamera(
        CameraUpdate.newLatLng(pos),
      );
    }
  }

  @override
  void onClose() {
    mapController.value?.dispose();
    super.onClose();
  }
}
