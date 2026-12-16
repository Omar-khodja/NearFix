import 'dart:async';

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
    String usertype,
    String otpCode,
    String verificationId,
  ) async {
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
          .set({
            "Id": userCredential.user!.uid,
            'FullName': fullName,
            'PhoneNumber': phoneNumber,
            "UserType": usertype,
          });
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
      return Left(errorHandler.handleExeptions(e));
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

  Future<Either<String, UserModel>> singIn(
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

      return Right(
        UserModel(
          uid: userCredential.user!.uid,
          fullName: userDoc['FullName'],
          phoneNumber: userDoc['PhoneNumber'],
          userType: userDoc['UserType'],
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

  Future<Either<String, String>> sendOtp(String phoneNumber) async {
    final completer = Completer<Either<String, String>>();

    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: _formatAlgerianPhone(phoneNumber), // +213xxxxxxxxx
      verificationCompleted: (PhoneAuthCredential credential) async {
        await firebaseAuthInstance.signInWithCredential(credential);
      },
      verificationFailed: (FirebaseAuthException e) {
        completer.complete(Left(errorHandler.handleExeptions(e)));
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
}
