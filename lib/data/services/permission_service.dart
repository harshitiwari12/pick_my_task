import 'package:permission_handler/permission_handler.dart';
import '../models/permission_model.dart';

class PermissionService {
  Future<PermissionModel> checkLocationPermissions() async {
    final fine = await Permission.location.isGranted;
    final coarse = await Permission.locationWhenInUse.isGranted; // Android semantics
    if (fine || coarse) {
      return PermissionModel(status: PermissionStatusType.granted, message: 'Location granted');
    }

    final status = await Permission.location.status;
    if (status.isDenied) {
      return PermissionModel(status: PermissionStatusType.denied, message: 'Denied');
    } else if (status.isPermanentlyDenied) {
      return PermissionModel(status: PermissionStatusType.permanentlyDenied, message: 'Permanently denied');
    } else if (status.isRestricted) {
      return PermissionModel(status: PermissionStatusType.restricted, message: 'Restricted');
    } else {
      return PermissionModel(status: PermissionStatusType.unknown, message: 'Unknown');
    }
  }

  Future<PermissionModel> requestLocationPermissions() async {
    final result = await Permission.location.request();
    if (result.isGranted) {
      return PermissionModel(status: PermissionStatusType.granted, message: 'Granted');
    } else if (result.isPermanentlyDenied) {
      return PermissionModel(status: PermissionStatusType.permanentlyDenied, message: 'Permanently denied');
    } else if (result.isDenied) {
      return PermissionModel(status: PermissionStatusType.denied, message: 'Denied');
    } else {
      return PermissionModel(status: PermissionStatusType.unknown, message: 'Unknown');
    }
  }
}
