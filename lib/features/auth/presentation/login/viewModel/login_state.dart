
sealed class LoginState {}

final class LoginInitial extends LoginState {}
final class PasswordVisible extends LoginState {}
final class LoginLoading extends LoginState {}
final class LoginSuccess extends LoginState {
  final String uid;
  LoginSuccess(this.uid);
}
final class LoginFailure extends LoginState {
  final String errorMessage;
  LoginFailure(this.errorMessage);
}
final class LoginWithGoogleLoading extends LoginState {}
final class LoginWithGoogleSuccess extends LoginState {
  final String uid;
  LoginWithGoogleSuccess(this.uid);
}
final class LoginWithGoogleFailure extends LoginState {
  final String errorMessage;
  LoginWithGoogleFailure(this.errorMessage);
}
