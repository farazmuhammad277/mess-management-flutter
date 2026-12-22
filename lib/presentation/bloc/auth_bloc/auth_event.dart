import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable{}

class SignUpEvent extends AuthEvent{
  final String rank;
  final String name;
  final String pakNo;
  final String password;
  final String role;

  SignUpEvent({required this.rank, required this.name,
    required this.pakNo, required this.password,
  required this.role});
  @override
  List<Object?> get props => [rank,name,pakNo,password,role];

}

class LogInEvent extends AuthEvent{
  final String pakNo;
  final String password;

  LogInEvent({required this.pakNo, required this.password});

  @override
  // TODO: implement props
  List<Object?> get props =>[password,pakNo];
}
class LoadUserRoleEvent extends AuthEvent {
   LoadUserRoleEvent();

  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class SignOutEvent extends AuthEvent {
   SignOutEvent();

  @override
  // TODO: implement props
  List<Object?> get props => [];
}