import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationModel {
  new({
    this.id,
    required this.fullName,
    required this.userid,
    required this.requestDate,
    required this.lat,
    required this.lon,
    required this.phoneNumber,
    this.state = false,
    this.profileImage,
  });
  final String? id;
  final String userid;
  final String fullName;
  final String phoneNumber;
  final String? profileImage;
  final DateTime requestDate;
  final double lat;
  final double lon;
  final bool state;
  NotificationModel copyWith({
    String? phoneNumber,
    String? fullName,
    String? profileImage,
    DateTime? requestDate,
    double? lat,
    double? lon,
    bool? state,
    String? userid,
  }) {
    return NotificationModel(
      phoneNumber: phoneNumber ?? this.phoneNumber,
      userid: userid ?? this.userid,
      fullName: fullName ?? this.fullName,
      profileImage: profileImage ?? this.profileImage,
      requestDate: requestDate ?? this.requestDate,
      lat: lat ?? this.lat,
      lon: lon ?? this.lon,
      state: state ?? this.state,
    );
  }

  factory NotificationModel.fromJson(Map<String, dynamic> json , String id) {
    return NotificationModel(
      id:id ,
      userid: json['UserID'] as String,
      phoneNumber: json["PhoneNumber"] as String,
      fullName: json['FullName'] as String,
      profileImage: json['ProfileImage'] as String?,
      requestDate: json['RequestDate'] is Timestamp
          ? (json['RequestDate'] as Timestamp).toDate()
          : DateTime.parse(json['RequestDate'] as String),
      lat: (json['Lat'] as num).toDouble(),
      lon: (json['Lon'] as num).toDouble(),
      state: json['State'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "UserId": userid,
      'FullName': fullName,
      'ProfileImage': profileImage,
      'RequestDate': Timestamp.fromDate(requestDate),
      'Lat': lat,
      'Lon': lon,
      'State': state,
      "PhoneNumber": phoneNumber,
    };
  }
}
