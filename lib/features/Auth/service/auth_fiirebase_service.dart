import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dart_either/dart_either.dart';
import 'package:fixnear/core/error/firebase_error_handler.dart';
import 'package:fixnear/features/Auth/model/user_model.dart';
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
