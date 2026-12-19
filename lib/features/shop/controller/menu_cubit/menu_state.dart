part of 'menu_cubit.dart';

sealed class MenuState extends Equatable {
  const MenuState();

  @override
  List<Object> get props => [];
}

final class MenuLoading extends MenuState {}

final class MenuData extends MenuState {
  const MenuData({required this.menu, this.errorMessage});
  final List<ServiceMenuModel> menu;
  final String? errorMessage;
  @override
  List<Object> get props => [menu];
}

final class MenuError extends MenuState {
  const MenuError(this.error);
  final String error;
  @override
  List<Object> get props => [error];
}
