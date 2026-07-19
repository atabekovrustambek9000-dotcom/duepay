class CardApplicationFieldModel {
  String firstName;
  String lastName;
  String email;
  String phoneNumber;
  String address;
  String city;
  String state;
  String country;
  String postalCode;
  String dob;

  CardApplicationFieldModel({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phoneNumber,
    required this.address,
    required this.city,
    required this.state,
    required this.country,
    required this.postalCode,
    required this.dob,
  });

  // Convert from JSON
  factory CardApplicationFieldModel.fromJson(Map<String, dynamic> json) {
    return CardApplicationFieldModel(
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phone_number'] ?? '',
      address: json['address'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      country: json['country'] ?? '',
      postalCode: json['postal_code'] ?? '',
      dob: json['dob'] ?? '',
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'phone_number': phoneNumber,
      'address': address,
      'city': city,
      'state': state,
      'country': country,
      'postal_code': postalCode,
      'dob': dob,
    };
  }
}