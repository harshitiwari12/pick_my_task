import 'package:flutter/material.dart';
import '../data/models/permission_model.dart';

class PermissionCard extends StatelessWidget {
  final PermissionModel permissionModel;
  final VoidCallback onRequest;

  const PermissionCard({Key? key, required this.permissionModel, required this.onRequest}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final granted = permissionModel.status == PermissionStatusType.granted;
    final text = permissionModel.message.isNotEmpty ? permissionModel.message : (granted ? 'Granted' : 'Not Granted');

    return Card(
      color: granted ? Colors.green.shade50 : null,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Icon(granted ? Icons.location_on : Icons.location_off, color: granted ? Colors.green : Colors.red),
            const SizedBox(width: 12),
            Expanded(child: Text('Permission: $text',style:TextStyle(color: Colors.blue,fontWeight: FontWeight.bold),)),
            ElevatedButton(
              onPressed: onRequest,
              child: Text(granted ? 'Re-check' : 'Request'),
            ),
          ],
        ),
      ),
    );
  }
}
