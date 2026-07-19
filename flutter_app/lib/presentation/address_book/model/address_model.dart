class AddressModel {
  int? id;
  String name;
  String phone;
  String state;
  String city;
  String address;
  String type;

  AddressModel({
    this.id,
    required this.name,
    required this.phone,
    required this.state,
    required this.city,
    required this.address,
    required this.type,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) => AddressModel(
    id: json["id"],
    name: json["full_name"],
    phone: json["phone"],
    state: json["region"],
    city: json["city"],
    address: json["address"],
    type: json["type"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "full_name": name,
    "phone": phone,
    "region": state,
    "city": city,
    "address": address,
    "type": type,
  };
}
