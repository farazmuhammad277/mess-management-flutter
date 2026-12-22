import 'package:dartz/dartz.dart';
import 'package:mess_managament/domain/menu_display/entity/menu_entity.dart';

abstract class MenuRepository {
  Future<Either<String,List<MenuEntity>>> getMenuDetail();
  Future<Either<String,void>> saveMenu(MenuEntity menu);
  Future<Either<String,void>> deleteMenuItem(String menuId);


}