class AppUser {
  final String email;
  final String username;
  final String password; 

  AppUser({
    required this.email,
    required this.username,
    required this.password,
  });


  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'username': username,
      'password': password,
    };
  }


  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      email: map['email'],
      username: map['username'],
      password: map['password'],
    );
  }
}
