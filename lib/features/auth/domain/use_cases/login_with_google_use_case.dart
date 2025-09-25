import 'package:injectable/injectable.dart';

import '../entities/response/auth_response.dart';
import '../repositories/auth_repository.dart';

@injectable
class LoginWithGoogleUseCase {
  AuthRepository authRepository;
  LoginWithGoogleUseCase({required this.authRepository});

  Future<AuthResponse> invoke() {
    return authRepository.singInWithGoogle();
  }
}
