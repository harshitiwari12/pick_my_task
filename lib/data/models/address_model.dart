class AddressModel {
  final String fullAddress;
  final String city;
  final String state;
  final String postalCode;

  AddressModel({
    required this.fullAddress,
    required this.city,
    required this.state,
    required this.postalCode,
  });

  factory AddressModel.empty() => AddressModel(
    fullAddress: '',
    city: '',
    state: '',
    postalCode: '',
  );

  @override
  String toString() {
    return '$fullAddress, $city, $state - $postalCode';
  }
}
