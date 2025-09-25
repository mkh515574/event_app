
import '../../domain/entities/request/login_request.dart';
import '../models/request/login_request_dto.dart';

extension LoginRequestMapper on LoginRequest {
  LoginRequestDto toLoginRequest() {
    return LoginRequestDto(email: email, password: password);
  }
}
