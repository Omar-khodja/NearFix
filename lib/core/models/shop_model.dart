class ShopModel {
  final String id;
  final String ownerId;
  final String shopName;
  final String phoneNumber;
  final String address;
  final double latitude;
  final double longitude;
  final String imageUrl;
  final String shoptype;
  final bool isOpen;

  ShopModel({
    required this.id,
    required this.ownerId,
    required this.shopName,
    required this.phoneNumber,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.imageUrl,
    required this.isOpen,
    required this.shoptype
  });

  factory ShopModel.fromJson(Map<String, dynamic> json) {
    return ShopModel(
      id: json['id'],
      ownerId: json['ownerId'],
      shopName: json['shopName'],
      phoneNumber: json['phoneNumber'],
      address: json['address'],
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      imageUrl: json['imageUrl'],
      shoptype: json['imageUrl'],
      isOpen: json['isOpen'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'ownerId': ownerId,
      'shopName': shopName,
      'phoneNumber': phoneNumber,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'imageUrl': imageUrl,
      "shoptype": "",
      'isOpen': isOpen,
    };
  }
}
