import 'package:equatable/equatable.dart';
import 'package:fixnear/core/models/user_model.dart';

sealed class AuthCubitState extends Equatable {
  const AuthCubitState();
}

final class AuthInitState extends AuthCubitState {
  const AuthInitState();
  @override
  List<Object?> get props => [];
}

final class AuthLoadingState extends AuthCubitState {
  const AuthLoadingState();
  @override
  List<Object?> get props => [];
}

final class AuthCreateAccountState extends AuthCubitState {
  const AuthCreateAccountState();
  @override
  List<Object?> get props => [];
}

final class OTPCodeSent extends AuthCubitState {
  const OTPCodeSent({
    required this.verificationId,
    required this.isSignUp,
    this.user,
  });
  final String verificationId;
  final UserModel? user;
  final bool isSignUp;
  @override
  List<Object?> get props => [verificationId, user];
}

final class OTPCodeFailedState extends AuthCubitState {
  const OTPCodeFailedState(this.errorMessage);
  final String errorMessage;
  @override
  List<Object?> get props => [errorMessage];
}

final class AuthenticatedState extends AuthCubitState {
  const AuthenticatedState(this.user);
  final UserModel user;
  @override
  List<Object?> get props => [user];
}

final class UnAuthenticatedState extends AuthCubitState {
  const UnAuthenticatedState();
  @override
  List<Object?> get props => [];
}

final class AuthFailedState extends AuthCubitState {
  const AuthFailedState(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}
