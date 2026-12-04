class UserModel {
  UserModel({
    this.uid,
    required this.fullName,
    required this.phoneNumber,
    required this.email,
    required this.userType,
    this.profileUrl,
  });
  final String? uid;
  final String fullName;
  final String phoneNumber;
  final String email;
  final String userType;
  final String? profileUrl;
}

enum UserType { customer, provider }
