import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dart_either/dart_either.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:fixnear/core/error/firebase_error_handler.dart';
import 'package:fixnear/core/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthFirebaseService {
  AuthFirebaseService({
    required this.firebaseAuthInstance,
    required this.firestoreInstance,
    required this.errorHandler,
    required this.storage,
  });
  final FirebaseAuth firebaseAuthInstance;
  final FirebaseFirestore firestoreInstance;
  final FirebaseErrorHandler errorHandler;
  final FirebaseStorage storage;

  Future<Either<String, UserModel>> fetchUserData(String userId) async {
    try {
      final userDoc = await firestoreInstance
          .collection("users")
          .doc(userId)
          .get();
      final doc = userDoc.data();
      return Right(UserModel.fromJson(doc!, userDoc.id));
    } catch (e) {
      return Left(errorHandler.handleExceptions(e));
    }
  }

  Future<Either<String, UserModel>> registerUser(
    String fullName,
    String phoneNumber,
    String usertype,
    String otpCode,
    String verificationId,
  ) async {
    final user = UserModel(
      fullName: fullName,
      phoneNumber: phoneNumber,
      userType: usertype,
      profileUrl: "",
    );
    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: otpCode,
      );
      final userCredential = await firebaseAuthInstance.signInWithCredential(
        credential,
      );

      await firestoreInstance
          .collection('users')
          .doc(userCredential.user!.uid)
          .set(user.toJson());
      if (usertype == UserType.provider.name) {
        await _createShop(userCredential.user!.uid, phoneNumber, fullName);
      }
      return Right(
        UserModel(
          uid: userCredential.user!.uid,
          fullName: fullName,
          phoneNumber: phoneNumber,
          userType: usertype,
        ),
      );
    } catch (e) {
      return Left(errorHandler.handleExceptions(e));
    }
  }

  Future<void> _createShop(
    String userId,
    String phoneNumber,
    String name,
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

  Future<Either<String, UserModel>> signIn(
    String verificationId,
    String otpCode,
  ) async {
    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: otpCode,
      );

      final userCredential = await firebaseAuthInstance.signInWithCredential(
        credential,
      );

      final userDoc = await firestoreInstance
          .collection('users')
          .doc(userCredential.user!.uid)
          .get();

      return Right(UserModel.fromJson(userDoc.data()!, userDoc.id));
    } catch (e) {
      return Left(errorHandler.handleExceptions(e));
    }
  }

  Future<String> signOut() async {
    try {
      await firebaseAuthInstance.signOut();
      return "Logged Out Successfully";
    } catch (e) {
      return errorHandler.handleExceptions(e);
    }
  }

  Future<Either<String, String>> sendOTP(String phoneNumber) async {
    final completer = Completer<Either<String, String>>();

    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: _formatAlgerianPhone(phoneNumber), // +213xxxxxxxxx
      verificationCompleted: (PhoneAuthCredential credential) async {
        await firebaseAuthInstance.signInWithCredential(credential);
      },
      verificationFailed: (FirebaseAuthException e) {
        completer.complete(Left(errorHandler.handleExceptions(e)));
      },
      codeSent: (String verificationId, int? resendToken) {
        completer.complete(Right(verificationId));
      },
      codeAutoRetrievalTimeout: (String verificationId) {},
    );
    return completer.future;
  }

  String _formatAlgerianPhone(String phoneNumber) {
    if (phoneNumber.startsWith('0')) {
      return '+213${phoneNumber.substring(1)}';
    }
    return '+213$phoneNumber';
  }

  Future<Either<String, void>> saveChanges(UserModel user) async {
    try {
      final userId = firebaseAuthInstance.currentUser!.uid;

      firestoreInstance.collection("users").doc(userId).update({
        "FullName": user.fullName,
      });
      return const Right(null);
    } catch (e) {
      return Left(errorHandler.handleExceptions(e));
    }
  }
}
