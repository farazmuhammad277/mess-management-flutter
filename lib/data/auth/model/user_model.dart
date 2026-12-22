import 'package:mess_managament/domain/auth/entities/user_entity.dart';

class UserModel extends UserEntity {

  UserModel({
    required super.uid,
    required super.rank,
    required super.name,
    required super.pakNo,
    required super.role,
  });


  // region CFN jsonMethods

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid']?.toString ()?? "",
      rank: json['rank'] ?.toString () ?? "",
      name: json['name'] ?.toString ()?? "",
      pakNo: json['pakNo'] ?.toString () ?? "",
      role: json['role'] ?.toString () ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'rank': rank,
      'name': name,
      'pakNo': pakNo,
      'role': role,
    };
  }
// endregion CFN jsonMethods
}
