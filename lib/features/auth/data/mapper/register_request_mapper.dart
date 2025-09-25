
import '../../domain/entities/request/register_request.dart';
import '../models/request/register_request_dto.dart';

extension RegisterRequestMapper on RegisterRequest {
  RegisterRequestDto toRegisterRequest() {
    return RegisterRequestDto(
      name: name,
      email: email,
      password: password,
      rePassword: rePassword,
    );
  }
}
