import 'package:dartz/dartz.dart';
import 'package:mess_managament/data/auth/model/user_creation_req.dart';

import '../../../core/usecase/usecase.dart';
import '../../../service_locator.dart';
import '../repository/auth_repository.dart';

class SignupUseCase extends UseCase<Either,UserCreation> {
  @override
  Future<Either> call({UserCreation? params})async {
    if(params!.pakNo!.isEmpty){
      return Left("Please Enter Your Pak No");
    }
    if (params.password!.length < 6) {
      return Left("Password must be 6+ characters");
    }
    if(params.rank!.isEmpty){
      return Left("Please Enter Your Rank");
    }
    if(params.name!.isEmpty){
      return Left("Please Enter Your Name");
    }
    // We pass the entity to the repository to be saved
    return sl<AuthRepository>().signUp(params);
  }
}