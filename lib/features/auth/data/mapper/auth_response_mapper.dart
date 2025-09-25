
import '../../domain/entities/response/auth_response.dart';
import '../models/respose/auth_response_dto.dart';

extension AuthResponseMapper on AuthResponseDto {

  AuthResponse toDomain() {
    if (uid != null) {
      return AuthResponse.success(uid!);
    } else {
      return AuthResponse.failure(errorMessage ?? "Unknown error");
    }
  }
}
