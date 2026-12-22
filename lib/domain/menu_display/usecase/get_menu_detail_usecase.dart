import 'package:dartz/dartz.dart';
import 'package:mess_managament/core/usecase/usecase.dart';
import 'package:mess_managament/domain/menu_display/entity/menu_entity.dart';
import 'package:mess_managament/domain/menu_display/repository/menu_repository.dart';

import '../../../service_locator.dart';

class GetMenuDetailUseCase extends UseCase<Either<String,List<MenuEntity>>,dynamic>{
  @override
  Future<Either<String,List<MenuEntity>>> call({params}) async{
    return sl<MenuRepository>().getMenuDetail();
  }

}