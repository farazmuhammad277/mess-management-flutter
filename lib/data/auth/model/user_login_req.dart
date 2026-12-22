class UserLogInReq{
  final String pakNo;
  final String password;

  UserLogInReq({required this.pakNo, required this.password});

  // region CFN copyWith

  UserLogInReq copyWith({
    String? pakNo,
    String? password,
  }) {
    return UserLogInReq(
      pakNo: pakNo ?? this.pakNo,
      password: password ?? this.password
    );
  }
  // endregion CFN copyWith
}