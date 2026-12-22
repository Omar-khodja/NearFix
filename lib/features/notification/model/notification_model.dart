import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationModel {
  new({
    required this.fullName,
    required this.userid,
    required this.requestDate,
    required this.lat,
    required this.lon,
     this.state = false,
    this.profileImage,
  });
  final String fullName;
  final String userid;
  final String? profileImage;
  final DateTime requestDate;
  final double lat;
  final double lon;
  final bool state;
  NotificationModel copyWith({
    String? fullName,
    String? profileImage,
    DateTime? requestDate,
    double? lat,
    double? lon,
    bool? state,
    String? userid,
  }) {
    return NotificationModel(
      userid: userid ?? this.userid,
      fullName: fullName ?? this.fullName,
      profileImage: profileImage ?? this.profileImage,
      requestDate: requestDate ?? this.requestDate,
      lat: lat ?? this.lat,
      lon: lon ?? this.lon,
      state: state ?? this.state,
    );
  }

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      userid: json['UserID'] as String,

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
    };
  }
}
