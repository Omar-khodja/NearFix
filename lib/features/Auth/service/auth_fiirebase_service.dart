import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dart_either/dart_either.dart';
import 'package:fixnear/features/Auth/model/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/rendering.dart';

class AuthFirebaseService {
  new({required this.firebaseAuthInstance, required this.firestoreInstance});
  final FirebaseAuth firebaseAuthInstance;
  final FirebaseFirestore firestoreInstance;
  Future<Either<String, UserModel>> registerUser(
    String fullName,
    String phoneNumber,
    String email,
    String password,
  ) async {
    try {
      UserCredential userCredential = await firebaseAuthInstance
          .createUserWithEmailAndPassword(email: email, password: password);
     await firestoreInstance.collection('users').doc(userCredential.user!.uid).set({
        "Id":userCredential.user!.uid,
        'FullName': fullName,
        'PhoneNumber': phoneNumber,
        'Email': email,
      });
      return Right(
        UserModel(
          uid: userCredential.user!.uid,
          fullName: fullName,
          phoneNumber: phoneNumber,
          email: email,
        ),
      );
    } on FirebaseException catch (e) {
      debugPrint("create accounte auth :****************** ${e.message}");
      return Left(e.message ?? 'An unknown error occurred.');
    } catch (e) {
      debugPrint("create accounte auth :****************** $e");

      return const Left('An unknown error occurred.');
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
        ),
      );
    } on FirebaseException catch (e) {
      return Left(e.message ?? 'An unknown error occurred.');
    } catch (e) {
      return const Left('An unknown error occurred.');
    }
  }
}
