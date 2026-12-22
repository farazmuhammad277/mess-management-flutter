import 'package:dartz/dartz.dart';
import 'package:mess_managament/core/usecase/usecase.dart';
import 'package:mess_managament/domain/menu_display/entity/menu_entity.dart';

import '../../../service_locator.dart';
import '../repository/menu_repository.dart';

class DeleteMenuItemUseCase extends UseCase<Either<String,void>,String>{
  @override
  Future<Either<String,void>> call({String? params}) async{
    return sl<MenuRepository>().deleteMenuItem(params!);

  }

}