import 'dart:async';
import 'package:geolocator/geolocator.dart';
import '../models/location_model.dart';

class LocationService {
  StreamSubscription<Position>? _positionSubscription;

  Future<LocationModel> getCurrentLocation({LocationAccuracy accuracy = LocationAccuracy.high}) async {
    final position = await Geolocator.getCurrentPosition(desiredAccuracy: accuracy);
    return LocationModel(latitude: position.latitude, longitude: position.longitude, timestamp: DateTime.now());
  }

  Stream<LocationModel> startLocationStream({LocationAccuracy accuracy = LocationAccuracy.high, int distanceFilter = 10}) {
    final controller = StreamController<LocationModel>();
    _positionSubscription = Geolocator.getPositionStream(
      locationSettings: LocationSettings(accuracy: accuracy, distanceFilter: distanceFilter),
    ).listen((Position pos) {
      final model = LocationModel(latitude: pos.latitude, longitude: pos.longitude, timestamp: DateTime.now());
      controller.add(model);
    }, onError: (e) {
      controller.addError(e);
    });

    controller.onCancel = () {
      _positionSubscription?.cancel();
    };

    return controller.stream;
  }

  Future<void> stopLocationStream() async {
    await _positionSubscription?.cancel();
    _positionSubscription = null;
  }
}
