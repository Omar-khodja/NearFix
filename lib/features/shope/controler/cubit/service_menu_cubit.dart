import 'package:equatable/equatable.dart';
import 'package:fixnear/features/shope/model/service_menu_model.dart';
import 'package:fixnear/features/shope/service/shop_service_datasource.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'service_menu_state.dart';

class ServiceMenuCubit extends Cubit<ServiceMenuState> {
  ServiceMenuCubit({required this.datasource}) : super(ServiceMenuLoading());
  final ShopeServiceDatasource datasource;
  Future<void> addItemToMenu(ServiceMenuModel item) async {
    List<ServiceMenuModel> currentState = [];
    if (state is ServiceMenuData) {
      currentState = (state as ServiceMenuData).menu;
    }

    final response = await datasource.addToServiceMenu(item);
    response.fold(
      ifLeft: (value) {
        emit(ServiceMenuData(menu: currentState, errorMessage: value));
      },
      ifRight: (value) {
        emit(ServiceMenuData(menu: [...currentState, item]));
      },
    );
  }

  Future<void> featchMenu() async {
    emit(ServiceMenuLoading());

    final response = await datasource.featchServiceMenu();
    response.fold(
      ifLeft: (value) => emit(ServiceMenuError(value)),
      ifRight: (value) {
        debugPrint(value.toString());
        emit(ServiceMenuData(menu: value));
      },
    );
  }
}
