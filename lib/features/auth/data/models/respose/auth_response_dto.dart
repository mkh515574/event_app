class AuthResponseDto {
  final bool success;
  final String? uid;
  final String? errorMessage;

  AuthResponseDto.success(this.uid)
      : success = true,
        errorMessage = null;

  AuthResponseDto.failure(this.errorMessage)
      : success = false,
        uid = null;
}