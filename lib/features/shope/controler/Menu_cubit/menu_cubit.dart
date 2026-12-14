import 'package:equatable/equatable.dart';
import 'package:fixnear/core/error/applogger.dart';
import 'package:fixnear/features/shope/model/service_menu_model.dart';
import 'package:fixnear/features/shope/service/shop_service_datasource.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

part 'menu_state.dart';

class MenuCubit extends Cubit<MenuState> {
  MenuCubit({required this.datasource}) : super(MenuLoading());
  final ShopeServiceDatasource datasource;
  Future<void> addItemToMenu(ServiceMenuModel item) async {
    List<ServiceMenuModel> currentState = [];
    if (state is MenuData) {
      currentState = (state as MenuData).menu;
    }

    final response = await datasource.addToServiceMenu(item);
    response.fold(
      ifLeft: (value) {
        toastification.show(type: .warning, title: Text(value));
      },
      ifRight: (value) {
        final itemWithId = item.copyWith(id: value);

        emit(MenuData(menu: [...currentState, itemWithId]));
      },
    );
  }

  Future<void> editItem(ServiceMenuModel menuItem) async {
    final response = await datasource.editServiceMenu(menuItem);
    response.fold(
      ifLeft: (value) =>
          toastification.show(type: .warning, title: Text(value)),
      ifRight: (value) {
        final curretState = (state as MenuData).menu;
        final updateState = curretState
            .map((e) => e.id == menuItem.id ? menuItem : e)
            .toList();
        emit(MenuData(menu: updateState));
      },
    );
  }

  Future<void> deleteItem(String id) async {
    final response = await datasource.deleteFromServiceMenu(id);
    response.fold(
      ifLeft: (value) =>
          toastification.show(type: .warning, title: Text(value)),
      ifRight: (value) {
        final currentState = (state as MenuData).menu;
        final updatedList = currentState.where((e) => e.id != id).toList();
        emit(MenuData(menu: updatedList));
      },
    );
  }

  Future<void> featchMenu({String? userid}) async {
    emit(MenuLoading());
    AppLogger.i("featch menu ");
    final response = await datasource.featchMenu(id: userid);
    response.fold(
      ifLeft: (value) => emit(MenuError(value)),
      ifRight: (value) {
        debugPrint(value.toString());
        emit(MenuData(menu: value));
      },
    );
  }
}
