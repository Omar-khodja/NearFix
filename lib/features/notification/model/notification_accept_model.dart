import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationAccepttModel {
  NotificationAccepttModel({
    required this.shopName,
    required this.shopId,
    required this.accepteDate,

    required this.phoneNumber,
    this.profileImage,
  });

  final String shopId;
  final String shopName;
  final String phoneNumber;
  final String? profileImage;
  final DateTime accepteDate;


  // From JSON
  factory NotificationAccepttModel.fromJson(Map<String, dynamic> json) {
    return NotificationAccepttModel(
      shopId: json['shopId'] as String,
      shopName: json['shopName'] as String,
      phoneNumber: json['phoneNumber'] as String,
      profileImage: json['profileImage'] as String?,
      accepteDate: (json['accepteDate'] as Timestamp).toDate(),

    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'shopId': shopId,
      'shopName': shopName,
      'phoneNumber': phoneNumber,
      'profileImage': profileImage,
      'accepteDate': Timestamp.fromDate(accepteDate),

    };
  }

  // Copy With
  NotificationAccepttModel copyWith({
    String? shopId,
    String? shopName,
    String? phoneNumber,
    String? profileImage,
    DateTime? accepteDate,
    double? lat,
    double? lon,
  }) {
    return NotificationAccepttModel(
      shopId: shopId ?? this.shopId,
      shopName: shopName ?? this.shopName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profileImage: profileImage ?? this.profileImage,
      accepteDate: accepteDate ?? this.accepteDate,

    );
  }
}
