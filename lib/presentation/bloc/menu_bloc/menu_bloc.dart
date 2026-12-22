import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:mess_managament/domain/menu_display/usecase/delete_menu_item_usecase.dart';
import 'package:mess_managament/domain/menu_display/usecase/get_menu_detail_usecase.dart';
import 'package:mess_managament/domain/menu_display/usecase/save_menu_detail_usecase.dart';

import '../../../service_locator.dart';
import 'menu_event.dart';
import 'menu_state.dart';

class MenuBloc extends Bloc<MenuEvent, MenuState> {
  MenuBloc() : super(const MenuState()) {
    on<SaveMenuEvent>(_saveMenuEvent);
    on<GetMenuDetailEvent>(_getMenuDetailEvent);
    on<DeleteMenuItemEvent>(_deleteMenuItemEvent);
  }

  FutureOr<void> _saveMenuEvent(
      SaveMenuEvent event,
      Emitter<MenuState> emit,
      ) async {
    emit(state.copyWith(status: AppStatus.loading));

    final returnData = await sl<SaveMenuDetailUseCase>().call(
      params: event.menuEntity,
    );

    returnData.fold(
          (error) {
        emit(
          state.copyWith(
            status: AppStatus.fail,
            message: error.toString(),
          ),
        );
      },
          (data) {
        emit(
          state.copyWith(
            status: AppStatus.success,
            message: "Menu Saved Successfully",
          ),
        );
      },
    );
  }

  FutureOr<void> _getMenuDetailEvent(
      GetMenuDetailEvent event,
      Emitter<MenuState> emit,
      ) async {
    emit(state.copyWith(status: AppStatus.loading));

    final returnData = await sl<GetMenuDetailUseCase>().call();

    returnData.fold(
          (error) {
        emit(
          state.copyWith(
            status: AppStatus.fail,
            message: error.toString(),
          ),
        );
      },
          (data) {
        emit(
          state.copyWith(
            status: AppStatus.success,
            menus: data,
          ),
        );
      },
    );
  }

  FutureOr<void> _deleteMenuItemEvent(DeleteMenuItemEvent event,
      Emitter<MenuState> emit)async {
    emit (state.copyWith(status: AppStatus.loading, deleteId: event.id));
   final returnData= await sl<DeleteMenuItemUseCase>().call(params: event.id);
    returnData.fold((error){
      emit(state.copyWith(status: AppStatus.fail,
      message: error.toString(),
      clearDeletedId: true));
    }, (data){
      final updateMenus=state.menus.where((menu)=>menu.id!=event.id).toList();
      emit(state.copyWith(status: AppStatus.success,
          message: "Item deleted successfully",
      clearDeletedId: true,
      menus: updateMenus));
    });
  }
}