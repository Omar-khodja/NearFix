class UserModel {
  UserModel({
    this.uid,
    required this.fullName,
    required this.phoneNumber,
    required this.userType,
    this.profileUrl,
  });
  final String? uid;
  final String fullName;
  final String phoneNumber;
  final String userType;
  final String? profileUrl;

  Map<String, dynamic> toJson() {
    return {
      'Id': uid,
      'FullName': fullName,
      'PhoneNumber': phoneNumber,
      'UserType': userType,
      'ProfileUrl': profileUrl,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json, String id) {
    return UserModel(
      uid: id,
      fullName: json['FullName'] as String,
      phoneNumber: json['PhoneNumber'] as String,
      userType: json['UserType'] as String,
      profileUrl: json['ProfileUrl'] as String?,
    );
  }
  UserModel copyWith({
    String? uid,
    String? fullName,
    String? phoneNumber,
    String? userType,
    String? profileUrl,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      fullName: fullName ?? this.fullName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      userType: userType ?? this.userType,
      profileUrl: profileUrl ?? this.profileUrl,
    );
  }
}

enum UserType { customer, provider }
