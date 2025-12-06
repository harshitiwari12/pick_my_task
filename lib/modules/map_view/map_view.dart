import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'map_controller.dart';

class MapView extends GetView<MapController> {
  const MapView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // initial camera position fallback
    final initPos = CameraPosition(target: LatLng(20.5937, 78.9629), zoom: 5);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Map'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: controller.refresh,
          )
        ],
      ),
      body: Obx(() {
        final markers = controller.markers;
        final polyPoints = controller.polylinePoints;
        return GoogleMap(
          initialCameraPosition: initPos,
          myLocationEnabled: true,
          myLocationButtonEnabled: true,
          zoomControlsEnabled: false,
          markers: markers,
          polylines: {
            if (polyPoints.length > 1)
              Polyline(
                polylineId: const PolylineId('history_path'),
                points: polyPoints,
                width: 4,
              )
          },
          onMapCreated: controller.onMapCreated,
        );
      }),
    );
  }
}
