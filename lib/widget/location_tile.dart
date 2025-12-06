import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../data/models/location_model.dart';

class LocationTile extends StatelessWidget {
  final LocationModel location;

  const LocationTile({Key? key, required this.location}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final time = DateFormat('yyyy-MM-dd HH:mm:ss').format(location.timestamp.toLocal());
    return ListTile(
      leading: const Icon(Icons.location_on),
      title: Text('${location.latitude.toStringAsFixed(6)}, ${location.longitude.toStringAsFixed(6)}'),
      subtitle: Text(time),
      dense: false,
    );
  }
}
