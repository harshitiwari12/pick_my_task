import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:pickmytask_app/core/constants/api_key.dart';
import '../models/address_model.dart';
import '../models/location_model.dart';

class GeocodingService {
  final String _baseUrl = 'https://maps.googleapis.com/maps/api/geocode/json';

  Future<AddressModel> getAddressFromLocation(LocationModel loc) async {
    final url = Uri.parse('$_baseUrl?latlng=${loc.latitude},${loc.longitude}&key=$GOOGLE_MAPS_API_KEY');
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Failed to fetch address: ${response.statusCode}');
    }

    final Map<String, dynamic> json = jsonDecode(response.body);
    if (json['status'] != 'OK' || json['results'] == null || json['results'].isEmpty) {
      return AddressModel.empty();
    }

    final result = json['results'][0] as Map<String, dynamic>;
    final formatted = result['formatted_address'] as String? ?? '';
    // parse address components for city/state/postal_code
    String city = '';
    String state = '';
    String postalCode = '';

    final components = (result['address_components'] as List<dynamic>? ?? []);
    for (var comp in components) {
      final types = (comp['types'] as List<dynamic>).cast<String>();
      final longName = comp['long_name'] as String? ?? '';
      if (types.contains('locality')) {
        city = longName;
      } else if (types.contains('administrative_area_level_1')) {
        state = longName;
      } else if (types.contains('postal_code')) {
        postalCode = longName;
      } else if (city.isEmpty && types.contains('sublocality')) {
        city = city.isEmpty ? longName : city;
      }
    }

    return AddressModel(fullAddress: formatted, city: city, state: state, postalCode: postalCode);
  }
}
