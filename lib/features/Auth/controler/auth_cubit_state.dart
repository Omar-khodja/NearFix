import 'package:equatable/equatable.dart';
import 'package:fixnear/features/Auth/model/user_model.dart';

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

final class AuthenticatedState extends AuthCubitState {
  const AuthenticatedState(this.user);
  final UserModel user;
  @override
  List<Object?> get props => [];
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
  List<Object?> get props => [];
}
