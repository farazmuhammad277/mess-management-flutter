import 'package:dartz/dartz.dart';
import 'package:mess_managament/data/menu/data_source/menu_firebase_services.dart';
import 'package:mess_managament/domain/menu_display/entity/menu_entity.dart';
import 'package:mess_managament/domain/menu_display/repository/menu_repository.dart';

import '../../../service_locator.dart';

class MenuRepositoryImpl extends MenuRepository {
  @override
  Future<Either<String, List<MenuEntity>>> getMenuDetail() {
return sl<MenuFirebaseServices>().getMenuDetail();
    
  }

  @override
  Future<Either<String, void>> saveMenu(MenuEntity menu) {
    return sl<MenuFirebaseServices>().saveMenu(menu);
  }

  @override
  Future<Either<String, void>> deleteMenuItem(String menuId) {
    return sl<MenuFirebaseServices>().deleteMenuItem(menuId);
  }
}