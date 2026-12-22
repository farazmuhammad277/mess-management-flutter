
import 'package:equatable/equatable.dart';

enum AppStatus{initial,loading,failure,success}
class AuthState extends Equatable{
  final String message;
  final AppStatus status;
  final String? role;
  final bool clearRole;

   AuthState({this.message="", this.status=AppStatus.initial,this.role,this.clearRole=false});
  AuthState copyWith({String? message, AppStatus? status,String? role,bool clearRole = false,}){
    return AuthState(
        message: message??this.message,
      status: status??this.status,
      role: clearRole?null:(role??this.role)
    );
  }
  @override

  List<Object?> get props => [message,status,role,clearRole];

}

