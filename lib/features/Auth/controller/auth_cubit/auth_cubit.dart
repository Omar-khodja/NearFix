import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:fixnear/core/models/user_model.dart';
import 'package:fixnear/features/auth/controller/auth_cubit/auth_cubit_state.dart';
import 'package:fixnear/features/auth/service/auth_firebase_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:toastification/toastification.dart';

class AuthCubit extends Cubit<AuthCubitState> {
  AuthCubit({
    required this.service,
    required this.firebaseAuthInstance,
    required this.imagePicker,
  }) : super(const AuthInitState()) {
    checkAuthStatus();
  }
  final ImagePicker imagePicker;

  final AuthFirebaseService service;
  final FirebaseAuth firebaseAuthInstance;

  void checkAuthStatus() async {
    final user = firebaseAuthInstance.currentUser;
    emit(const AuthLoadingState());

    if (user != null) {
      final response = await service.fetchUserData(user.uid);
      await response.fold(
        ifLeft: (failure) {
          emit(const UnAuthenticatedState());
        },
        ifRight: (user) {
          emit(AuthenticatedState(user));
        },
      );
    } else {
      emit(const AuthInitState());
    }
  }

  Future<void> signIn(String verificationId, String otpCode) async {
    final response = await service.signIn(verificationId, otpCode);
    await response.fold(
      ifLeft: (failure) {
        Toastification().show(title: Text(failure), type: .error);
      },
      ifRight: (user) {
        emit(const AuthLoadingState());
        emit(AuthenticatedState(user));
      },
    );
  }

  Future<void> sendOTP({
    required String phoneNumber,
    UserModel? user,
    required bool isSignUp,
  }) async {
    emit(const AuthLoadingState());

    final response = await service.sendOTP(phoneNumber);
    response.fold(
      ifLeft: (value) {
        toastification.show(title: Text(value), type: .error);
        emit(const AuthInitState());
      },
      ifRight: (value) => emit(
        OTPCodeSent(verificationId: value, isSignUp: isSignUp, user: user),
      ),
    );
  }

  Future<void> createAccount(
    String fullName,
    String phoneNumber,
    String usertype,
    String otpCode,
    String verificationId,
  ) async {
    final response = await service.registerUser(
      fullName,
      phoneNumber,
      usertype,
      otpCode,
      verificationId,
    );
    await response.fold(
      ifLeft: (failure) {
        Toastification().show(title: Text(failure), type: .error);
      },
      ifRight: (user) {
        emit(AuthenticatedState(user));
      },
    );
  }

  Future<void> signOut() async {
    await service.signOut();
    emit(const UnAuthenticatedState());
  }

  Future<void> createScreen() async {
    emit(const AuthCreateAccountState());
  }

  Future<void> logInScreen() async {
    emit(const AuthInitState());
  }

  Future<File?> pickImage() async {
    final XFile? image = await imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image == null) return null;

    final compressedImage = await FlutterImageCompress.compressAndGetFile(
      image.path,
      '${image.path}_compressed.jpg',
      quality: 80,
      minHeight: 500,
      minWidth: 500,
    );

    if (compressedImage == null) return null;

    return File(compressedImage.path);
  }

  Future<void> saveChanges(UserModel user) async {
    final response = await service.saveChanges(user);

    response.fold(
      ifLeft: (value) {},
      ifRight: (value) {
        emit(AuthenticatedState(user));
      },
    );
  }
}
