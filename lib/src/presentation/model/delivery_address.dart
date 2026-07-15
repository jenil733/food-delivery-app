class DeliveryAddress {
  const DeliveryAddress({
    required this.fullName,
    required this.phoneNumber,
    required this.pincode,
    required this.address,
    required this.city,
    required this.state,
    this.landmark = '',
  });

  final String fullName;
  final String phoneNumber;
  final String pincode;
  final String address;
  final String landmark;
  final String city;
  final String state;

  String get formattedAddress {
    final firstLine = [
      address,
      landmark,
    ].where((part) => part.trim().isNotEmpty).join(', ');
    return '$firstLine\n$city, $state - $pincode';
  }
}
