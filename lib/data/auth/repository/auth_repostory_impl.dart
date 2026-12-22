import 'package:dartz/dartz.dart';
import 'package:mess_managament/data/auth/data_source/auth_firebase_services.dart';
import 'package:mess_managament/data/auth/model/user_creation_req.dart';
import 'package:mess_managament/data/auth/model/user_login_req.dart';
import 'package:mess_managament/domain/auth/repository/auth_repository.dart';

import '../../../service_locator.dart';

class AuthRepositoryImpl extends AuthRepository{
  @override
  Future<Either<String, void>> signUp(UserCreation userCreation) async {
return sl<AuthFirebaseServices>().signUp(userCreation);
  }

  @override
  Future<Either<String, dynamic>> logIn(UserLogInReq user) {
    return sl<AuthFirebaseServices>().logIn(user);
  }


}