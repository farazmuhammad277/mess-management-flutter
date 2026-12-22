import 'package:dartz/dartz.dart';
import 'package:mess_managament/data/auth/model/user_login_req.dart';

import '../../../core/usecase/usecase.dart';
import '../../../service_locator.dart';
import '../repository/auth_repository.dart';

class LoginUseCase extends UseCase<Either,UserLogInReq> {
  @override
  Future<Either> call({UserLogInReq? params})async {
    if(params!.pakNo.isEmpty){
      return Left("Please Enter Your Pak No");
    }
    if (params.password.length < 6) {
      return Left("Password must be 6+ characters");
    }


    // We pass the entity to the repository to be saved
    return sl<AuthRepository>().logIn(params);
  }
}