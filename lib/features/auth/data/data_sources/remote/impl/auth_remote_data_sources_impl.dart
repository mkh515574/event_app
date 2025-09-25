import 'package:event_app/core/utils/firebase_service.dart';
import 'package:event_app/features/auth/data/mapper/auth_response_mapper.dart';
import 'package:event_app/features/auth/data/mapper/login_request_mapper.dart';
import 'package:event_app/features/auth/data/mapper/register_request_mapper.dart';

import 'package:injectable/injectable.dart';

import '../../../../domain/entities/request/login_request.dart';
import '../../../../domain/entities/request/register_request.dart';
import '../../../../domain/entities/response/auth_response.dart';
import '../auth_remote_data_sources.dart';

@Injectable(as: AuthRemoteDataSources)
class AuthRemoteDataSourcesImpl implements AuthRemoteDataSources {
  FirebaseService firebaseService;

  AuthRemoteDataSourcesImpl({required this.firebaseService});

  @override
  Future<AuthResponse> login(LoginRequest loginRequest) async {
    // TODO: implement login
    var response = await firebaseService.signIn(loginRequest.toLoginRequest());
    return response.toDomain();
  }

  @override
  Future<AuthResponse> register(RegisterRequest registerRequest) async {
    // TODO: implement register

    var response = await firebaseService.signUp(
      registerRequest.toRegisterRequest(),
    );
    return response.toDomain();
  }

  @override
  Future<AuthResponse> singInWithGoogle() async {
    // TODO: implement singInWithGoogle

    var response = await firebaseService.signInWithGoogle();
    return response.toDomain();
  }
}
