sealed class CreateEventStates{}
final class CreateEventInitial extends CreateEventStates {}
final class CreateEventLoading extends CreateEventStates {}
final class CreateEventSuccess extends CreateEventStates {
  final String uid;
  CreateEventSuccess(this.uid);
}
final class CreateEventFailure extends CreateEventStates {
  final String errorMessage;
  CreateEventFailure(this.errorMessage);
}
