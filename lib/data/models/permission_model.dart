enum PermissionStatusType { unknown, granted, denied, restricted, permanentlyDenied }

class PermissionModel {
  final PermissionStatusType status;
  final String message;
  PermissionModel({required this.status, this.message = ''});
  PermissionModel copyWith({PermissionStatusType? status, String? message}) {
    return PermissionModel(
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }
}
