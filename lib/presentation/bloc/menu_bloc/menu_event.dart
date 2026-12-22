
import 'package:equatable/equatable.dart';
import 'package:mess_managament/domain/menu_display/entity/menu_entity.dart';

abstract class  MenuEvent extends Equatable  {}

class SaveMenuEvent extends MenuEvent{
final MenuEntity menuEntity;

  SaveMenuEvent({required this.menuEntity});

  @override
  List<Object?> get props => [menuEntity];
}

class GetMenuDetailEvent extends MenuEvent{

  @override
  List<Object?> get props => [];
}

class DeleteMenuItemEvent extends MenuEvent{
  final String id;
  DeleteMenuItemEvent({required this.id});
  @override
  List<Object?> get props => [id];
}
