import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:fixnear/core/models/user_model.dart';
import 'package:fixnear/features/Auth/service/auth_fiirebase_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fixnear/core/controler/auth%20cubit/auth_cubit_state.dart';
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
      final response = await service.featchUserData(user.uid);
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
    final response = await service.singIn(verificationId, otpCode);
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

  Future<void> sentOtp({
    required String phoneNumber,
    UserModel? user,
    required bool isSingUp,
  }) async {
    emit(const AuthLoadingState());

    final response = await service.sendOtp(phoneNumber);
    response.fold(
      ifLeft: (value) {
        toastification.show(title: Text(value), type: .error);
        emit(const AuthInitState());
      },
      ifRight: (value) => emit(
        OtpCodeSent(verificationId: value, isSingUp: isSingUp, user: user),
      ),
    );
  }

  Future<void> createAccounte(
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

  Future<void> singOut() async {
    await service.singOut();
    emit(const UnAuthenticatedState());
  }

  Future<void> createScreen() async {
    emit(const AuthCreateAccounteState());
  }

  Future<void> logInScreen() async {
    emit(const AuthInitState());
  }

  Future<File?> pickeImage() async {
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
