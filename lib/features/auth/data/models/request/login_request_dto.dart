
class LoginRequestDto {
  final String? email;
  final String? password;


  LoginRequestDto ({
    this.email,
    this.password,
  });

   LoginRequestDto.fromJson(Map<String, dynamic> json) :this(
    email: json['email'],
    password: json['password'],
  );

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
    };
  }
}


