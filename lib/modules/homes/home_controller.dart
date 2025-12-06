import 'dart:async';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../core/utils/logger.dart';
import '../../data/models/address_model.dart';
import '../../data/models/location_model.dart';
import '../../data/models/permission_model.dart';
import '../../data/services/geocoding_service.dart';
import '../../data/services/location_service.dart';
import '../../data/services/permission_service.dart';

class HomeController extends GetxController {
  final LocationService locationService;
  final GeocodingService geocodingService;
  final PermissionService permissionService;

  HomeController({
    required this.locationService,
    required this.geocodingService,
    required this.permissionService,
  });

  // Reactive state
  final Rxn<LocationModel> currentLocation = Rxn<LocationModel>();
  final Rxn<AddressModel> currentAddress = Rxn<AddressModel>();
  final Rx<PermissionModel> permission = Rx<PermissionModel>(PermissionModel(status: PermissionStatusType.unknown));
  final RxList<LocationModel> history = <LocationModel>[].obs;
  final RxBool isTracking = false.obs;
  final RxBool isLoading = false.obs;

  StreamSubscription<LocationModel>? _locationSubscription;

  String get formattedTimestamp {
    final loc = currentLocation.value;
    if (loc == null) return '';
    return DateFormat('yyyy-MM-dd HH:mm:ss').format(loc.timestamp.toLocal());
  }

  @override
  void onInit() {
    super.onInit();
    _initPermissions();
  }

  Future<void> _initPermissions() async {
    final status = await permissionService.checkLocationPermissions();
    permission.value = status;
    logDebug('HomeController', 'Initial permission: ${status.status}');
  }

  Future<void> requestPermission() async {
    isLoading.value = true;
    try {
      final status = await permissionService.requestLocationPermissions();
      permission.value = status;
      if (status.status == PermissionStatusType.granted) {
        await fetchCurrentLocation();
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchCurrentLocation() async {
    try {
      isLoading.value = true;
      final loc = await locationService.getCurrentLocation();
      currentLocation.value = loc;
      _addToHistory(loc);
      await _fetchAddressForLocation(loc);
    } catch (e) {
      logDebug('HomeController', 'Error fetching location: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _fetchAddressForLocation(LocationModel loc) async {
    try {
      final addr = await geocodingService.getAddressFromLocation(loc);
      currentAddress.value = addr;
    } catch (e) {
      logDebug('HomeController', 'Geocoding error: $e');
      currentAddress.value = AddressModel.empty();
    }
  }

  void startTracking({int distanceFilter = 10}) {
    if (isTracking.value) return;
    isTracking.value = true;
    logDebug('HomeController', 'Starting tracking');
    _locationSubscription = locationService.startLocationStream(distanceFilter: distanceFilter).listen((loc) async {
      currentLocation.value = loc;
      _addToHistory(loc);
      await _fetchAddressForLocation(loc);
    }, onError: (e) {
      logDebug('HomeController', 'Location stream error: $e');
    });
  }

  void stopTracking() {
    if (!isTracking.value) return;
    isTracking.value = false;
    _locationSubscription?.cancel();
    _locationSubscription = null;
    locationService.stopLocationStream();
    logDebug('HomeController', 'Stopped tracking');
  }

  void _addToHistory(LocationModel loc) {
    // add at beginning to show latest first
    history.insert(0, loc);
    // optional: cap history length to keep memory bounded
    if (history.length > 200) {
      history.removeRange(200, history.length);
    }
    update();
  }

  void clearHistory() {
    history.clear();
    update();
  }

  @override
  void onClose() {
    _locationSubscription?.cancel();
    super.onClose();
  }
}
