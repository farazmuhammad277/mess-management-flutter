import 'package:equatable/equatable.dart';
import 'package:mess_managament/domain/menu_display/entity/menu_entity.dart';

enum AppStatus { initial, loading, success, fail }

class MenuState extends Equatable {
  final AppStatus status;
  final String? deleteId;
  final List<MenuEntity> menus;
  final String message;
  final bool clearDeletedId;

  const MenuState({
    this.status = AppStatus.initial,
    this.menus = const [],
    this.message = "",
    this.deleteId,
    this.clearDeletedId = false,
  });

  MenuState copyWith({
    AppStatus? status,
    List<MenuEntity>? menus,
    String? message,
    String? deleteId,
    bool clearDeletedId = false,
  }) {
    return MenuState(
      menus: menus ?? this.menus,
      status: status ?? this.status,
      message: message ?? this.message,
      deleteId: clearDeletedId ? null : (deleteId ?? this.deleteId),
      clearDeletedId: clearDeletedId,
    );
  }

  @override
  List<Object?> get props => [status, menus, message, deleteId, clearDeletedId];
}
