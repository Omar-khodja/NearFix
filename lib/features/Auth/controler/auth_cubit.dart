import 'package:firebase_auth/firebase_auth.dart';
import 'package:fixnear/features/Auth/model/user_model.dart';
import 'package:fixnear/features/Auth/service/auth_fiirebase_service.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fixnear/features/Auth/controler/auth_cubit_state.dart';

class AuthCubit extends Cubit<AuthCubitState> {
  AuthCubit({
    required this.authFiirebaseService,
    required this.firebaseAuthInstance,
  }) : super(const AuthInitState()) {
    checkAuthStatus();
  }

  final AuthFirebaseService authFiirebaseService;
  final FirebaseAuth firebaseAuthInstance;

  void checkAuthStatus() async {
    final user = firebaseAuthInstance.currentUser;
    emit(const AuthLoadingState());

    if (user != null) {
      final response = await authFiirebaseService.featchUserData(user.uid);
      await response.fold(
        ifLeft: (failure) {
          emit(AuthFailedState(failure));
        },
        ifRight: (user) {
          emit(AuthenticatedState(user));
        },
      );
    } else {
      emit(const AuthInitState());
    }
  }

  Future<void> signIn(String email, String password) async {
    emit(const AuthLoadingState());

    final response = await authFiirebaseService.singIn(email, password);
    await response.fold(
      ifLeft: (failure) {
        emit(AuthFailedState(failure));
      },
      ifRight: (user) {
        emit(AuthenticatedState(user));
      },
    );
  }

  Future<void> singOut() async {
    await authFiirebaseService.singOut();
    emit(const UnAuthenticatedState());
  }

  Future<void> createAccounte(
    String fullName,
    String phoneNumber,
    String email,
    String password,
    UserType usertype,
  ) async {
    emit(const AuthLoadingState());

    final response = await authFiirebaseService.registerUser(
      fullName,
      phoneNumber,
      email,
      password,
      usertype,
    );
    await response.fold(
      ifLeft: (failure) {
        emit(AuthFailedState(failure));
        debugPrint("create accounte failed");
      },
      ifRight: (user) {
        emit(AuthenticatedState(user));
        debugPrint("AUTHENTICATED");
      },
    );
  }
}
