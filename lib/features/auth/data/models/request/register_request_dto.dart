
class RegisterRequestDto {
  final String? email;
  final String? password;
  final String? name;
  final String? rePassword;

  RegisterRequestDto ({
    this.email,
    this.password,
    this.name,
    this.rePassword,
  });

  RegisterRequestDto.fromJson(Map<String, dynamic> json) :this(
    email: json['email'],
    password: json['password'],
    name: json['name'],
    rePassword: json['rePassword'],
  );

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      'name': name,
      'rePassword': rePassword,
    };
  }
}


