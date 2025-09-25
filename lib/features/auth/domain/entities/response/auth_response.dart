class AuthResponse {
  final bool success;
  final String? uid;
  final String? errorMessage;

  AuthResponse.success(this.uid)
      : success = true,
        errorMessage = null;
  AuthResponse.failure(this.errorMessage)
      : success = false,
        uid = null;

}