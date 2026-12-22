import 'package:dartz/dartz.dart';
import 'package:mess_managament/data/auth/model/user_login_req.dart';

import '../../../data/auth/model/user_creation_req.dart';
abstract class AuthRepository {
  Future<Either<String,void>>signUp(UserCreation userCreation);
  Future<Either<String, dynamic>> logIn(UserLogInReq user);
}