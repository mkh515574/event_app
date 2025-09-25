
sealed class RegisterState {}

final class RegisterInitial extends RegisterState {}
final class PasswordVisible extends RegisterState {}
final class RegisterLoading extends RegisterState {}
final class RegisterSuccess extends RegisterState {
  final String uid;
  RegisterSuccess(this.uid);
}
final class RegisterFailure extends RegisterState {
  final String errorMessage;
  RegisterFailure(this.errorMessage);
}
