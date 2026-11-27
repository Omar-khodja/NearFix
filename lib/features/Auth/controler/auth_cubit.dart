import 'package:firebase_auth/firebase_auth.dart';
import 'package:fixnear/features/Auth/service/auth_fiirebase_service.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fixnear/features/Auth/controler/auth_cubit_state.dart';

class AuthCubit extends Cubit<AuthCubitState> {
  AuthCubit({
    required this.authFiirebaseService,
    required this.firebaseAuthInstance,
  }) : super(const AuthInitState());

  final AuthFirebaseService authFiirebaseService;
  final FirebaseAuth firebaseAuthInstance;

  void checkAuthStatus() {
    final user = firebaseAuthInstance.currentUser;

    if (user != null) {
      /////////featch user info
    } else {
      emit(const AuthFailedState("login"));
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

  Future<void> createAccounte(
    String fullName,
    String phoneNumber,
    String email,
    String password,
  ) async {
    emit(const AuthLoadingState());

    final response = await authFiirebaseService.registerUser(
      fullName,
      phoneNumber,
      email,
      password,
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
