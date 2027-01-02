class ShopModel {
  final String id;
  final String ownerId;
  final String shopName;
  final String phoneNumber;
  final String address;
  final double latitude;
  final double longitude;
  final String? imageUrl;
  final List<String>? shopImages;
  final String shopType;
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
    required this.shopType,
    required this.ratingStars,
    required this.voteNumber,
    this.shopImages,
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
      imageUrl: json['ImageUrl'],
      shopType: json['ShopType'],
      isOpen: json['IsOpen'],
      ratingStars: (json["RatingStars"] as num).toInt(),
      voteNumber: (json["VoteNumber"] as num).toInt(),
      shopImages: (json['ShopImages'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "OwnerId": ownerId,
      "ShopName": shopName,
      "PhoneNumber": phoneNumber,
      "Address": address,
      "Latitude": latitude,
      "Longitude": longitude,
      "ImageUrl": imageUrl,
      "ShopType": shopType,
      "IsOpen": isOpen,
      "RatingStars": ratingStars,
      "VoteNumber": voteNumber,
      "ShopImages": shopImages,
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
    String? shopType,
    int? voteNumber,
    int? ratingStars,
    bool? isOpen,
    List<String>? shopImages,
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
      shopType: shopType ?? this.shopType,
      voteNumber: voteNumber ?? this.voteNumber,
      ratingStars: ratingStars ?? this.ratingStars,
      isOpen: isOpen ?? this.isOpen,
      shopImages: shopImages ?? this.shopImages,
    );
  }
}
