import 'package:dartz/dartz.dart';
import 'package:mess_managament/core/usecase/usecase.dart';
import 'package:mess_managament/domain/menu_display/entity/menu_entity.dart';

import '../../../service_locator.dart';
import '../repository/menu_repository.dart';

class SaveMenuDetailUseCase extends UseCase<Either<String,void>,MenuEntity>{
  @override
  Future<Either<String,void>> call({MenuEntity? params}) async{
    return sl<MenuRepository>().saveMenu(params!);

  }

}