import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dart_either/dart_either.dart';
import 'package:fixnear/core/error/firebase_error_handler.dart';
import 'package:fixnear/core/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthFirebaseService {
  new({
    required this.firebaseAuthInstance,
    required this.firestoreInstance,
    required this.errorHandler,
  });
  final FirebaseAuth firebaseAuthInstance;
  final FirebaseFirestore firestoreInstance;
  final FirebaseErrorHandler errorHandler;

  Future<Either<String, UserModel>> featchUserData(String userId) async {
    try {
      final userDoc = await firestoreInstance
          .collection("users")
          .doc(userId)
          .get();
      return Right(
        UserModel(
          uid: userId,
          fullName: userDoc['FullName'],
          phoneNumber: userDoc['PhoneNumber'],
          email: userDoc['Email'],
          userType: userDoc["UserType"],
        ),
      );
    } catch (e) {
      return Left(errorHandler.handleExeptions(e));
    }
  }

  Future<Either<String, UserModel>> registerUser(
    String fullName,
    String phoneNumber,
    String email,
    String password,
    UserType usertype,
  ) async {
    try {
      UserCredential userCredential = await firebaseAuthInstance
          .createUserWithEmailAndPassword(email: email, password: password);

      await firestoreInstance
          .collection('users')
          .doc(userCredential.user!.uid)
          .set({
            "Id": userCredential.user!.uid,
            'FullName': fullName,
            'PhoneNumber': phoneNumber,
            'Email': email,
            "UserType": usertype.name,
          });
      if (usertype == UserType.provider) {
        await _createShop(
          userCredential.user!.uid,
          phoneNumber,
          email,
          fullName,
        );
      }
      return Right(
        UserModel(
          uid: userCredential.user!.uid,
          fullName: fullName,
          phoneNumber: phoneNumber,
          email: email,
          userType: usertype.name,
        ),
      );
    } catch (e) {
      return Left(errorHandler.handleExeptions(e));
    }
  }

  Future<void> _createShop(
    String userId,
    String phoneNumber,
    String email,
    String name
  ) async {
    try {
      await firestoreInstance.collection('Shops').doc(userId).set({
        "OwnerId": userId,
        'ShopName': name,
        'PhoneNumber': phoneNumber,
        "Address": "Setif, Algeria",
        "Latitude": 36.1911,
        "Longitude": 5.4137,
        "ImageUrl": "",
        "IsOpen": false,
        "ShopType": "Shop",
        "RatingStars": 0,
        "VoteNumber": 0,
      });
    } catch (e) {
      rethrow;
    }
  }

  Future<Either<String, UserModel>> singIn(
    String email,
    String password,
  ) async {
    try {
      UserCredential userCredential = await firebaseAuthInstance
          .signInWithEmailAndPassword(email: email, password: password);
      final userDoc = await firestoreInstance
          .collection('users')
          .doc(userCredential.user!.uid)
          .get();
      return Right(
        UserModel(
          uid: userCredential.user!.uid,
          fullName: userDoc['FullName'],
          phoneNumber: userDoc['PhoneNumber'],
          email: userDoc['Email'],
          userType: userDoc["UserType"],
        ),
      );
    } catch (e) {
      return Left(errorHandler.handleExeptions(e));
    }
  }

  Future<String> singOut() async {
    try {
      await firebaseAuthInstance.signOut();
      return "Logged Out Successfully";
    } catch (e) {
      return errorHandler.handleExeptions(e);
    }
  }
}
