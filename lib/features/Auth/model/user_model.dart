class UserModel {
  UserModel({
    this.uid,
    required this.fullName,
    required this.phoneNumber,
    required this.email,
    required this.userType
  });
  final String? uid;
  final String fullName;
  final String phoneNumber;
  final String email;
  final String userType;
}

enum UserType { customer, provider }
