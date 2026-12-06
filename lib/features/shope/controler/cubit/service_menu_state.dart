part of 'service_menu_cubit.dart';

sealed class ServiceMenuState extends Equatable {
  const ServiceMenuState();

  @override
  List<Object> get props => [];
}

final class ServiceMenuLoading extends ServiceMenuState {}

final class ServiceMenuData extends ServiceMenuState {
  const new({required this.menu,this.errorMessage});
  final List<ServiceMenuModel> menu;
  final String? errorMessage;
  @override
  List<Object> get props => [menu];
}

final class ServiceMenuError extends ServiceMenuState {
  const new(this.error);
  final String error;
  @override
  List<Object> get props => [error];
}
