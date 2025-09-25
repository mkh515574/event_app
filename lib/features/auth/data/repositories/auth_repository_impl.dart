
import 'package:injectable/injectable.dart';

import '../../domain/entities/request/login_request.dart';
import '../../domain/entities/request/register_request.dart';
import '../../domain/entities/response/auth_response.dart';
import '../../domain/repositories/auth_repository.dart';
import '../data_sources/remote/auth_remote_data_sources.dart';

@Injectable(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  AuthRemoteDataSources remoteDataSources;
  AuthRepositoryImpl({required this.remoteDataSources});

  @override
  Future<AuthResponse> login(LoginRequest loginRequest) {
    // TODO: implement login
    return remoteDataSources.login(loginRequest);
  }

  @override
  Future<AuthResponse> register(RegisterRequest registerRequest) {
    // TODO: implement register

    return remoteDataSources.register(registerRequest);
  }

  @override
  Future<AuthResponse> singInWithGoogle() {
    // TODO: implement singInWithGoogle
    return remoteDataSources.singInWithGoogle();
  }
}
