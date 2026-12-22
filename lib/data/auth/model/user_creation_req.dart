class UserCreation {
  final String? rank;
  final String? name;
  final String? pakNo;
  final String? password;
  final String? role;


  UserCreation({
    required this.rank,
    required this.name,
    required this.pakNo,
    required this.password,
    required this.role
  });

  UserCreation copyWith({String? rank,
    String? name,
    String? pakNo,
    String? password,
    String? role,
  }) {
    return UserCreation(
      rank: rank??this.rank,
      name: name??this.name,
      pakNo: pakNo??this.pakNo,
      password:password??this.password,
      role: role??this.role

    );
  }
}
