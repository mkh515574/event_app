

import 'package:injectable/injectable.dart';

import '../entities/request/register_request.dart';
import '../entities/response/auth_response.dart';
import '../repositories/auth_repository.dart';
@injectable
class RegisterUseCase{
  AuthRepository authRepository ;
  RegisterUseCase({required this.authRepository});

  Future<AuthResponse> invoke(RegisterRequest registerRequest){
    return authRepository.register(registerRequest);
  }
}