class ShopModel {
  final String id;
  final String ownerId;
  final String shopName;
  final String phoneNumber;
  final String address;
  final double latitude;
  final double longitude;
  final String? imageUrl;
  final String shoptype;
  final int voteNumber;
  final int ratingStars;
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
    required this.shoptype,
    required this.ratingStars,
    required this.voteNumber,
  });

  factory ShopModel.fromJson(Map<String, dynamic> json, String id) {
    return ShopModel(
      id: id,
      ownerId: json['OwnerId'],
      shopName: json['ShopName'],
      phoneNumber: json['PhoneNumber'],
      address: json['Address'],
      latitude: (json['Latitude'] as num).toDouble(),
      longitude: (json['Longitude'] as num).toDouble(),
      imageUrl: json['imageUrl'],
      shoptype: json['ShopType'],
      isOpen: json['IsOpen'],
      ratingStars: (json["RatingStars"] as num).toInt(),
      voteNumber: (json["VoteNumber"] as num).toInt(),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "ownerId": ownerId,
      "ShopName": shopName,
      "PhoneNumber": phoneNumber,
      "Address": address,
      "Latitude": latitude,
      "Longitude": longitude,
      "imageUrl": imageUrl,
      "Shoptype": shoptype,
      "IsOpen": isOpen,
      "RatingStars": ratingStars,
      "VoteNumber": voteNumber,
    };
  }
   ShopModel copyWith({
    String? id,
    String? ownerId,
    String? shopName,
    String? phoneNumber,
    String? address,
    double? latitude,
    double? longitude,
    String? imageUrl,
    String? shoptype,
    int? voteNumber,
    int? ratingStars,
    bool? isOpen,
  }) {
    return ShopModel(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      shopName: shopName ?? this.shopName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      imageUrl: imageUrl ?? this.imageUrl,
      shoptype: shoptype ?? this.shoptype,
      voteNumber: voteNumber ?? this.voteNumber,
      ratingStars: ratingStars ?? this.ratingStars,
      isOpen: isOpen ?? this.isOpen,
    );
  }
}
