import 'package:labolsitadetrabajo/src/domain/models/AuthResponse.dart';

abstract class LoginEvent {}

class LoginInitEvent extends LoginEvent {}

class SaveUserSession extends LoginEvent {
  final AuthResponse authResponse;
  SaveUserSession({required this.authResponse});
}

class FormSubmit extends LoginEvent {}

class EmailChanged extends LoginEvent {
  final String value;
  EmailChanged({required this.value});
}

class PasswordChanged extends LoginEvent {
  final String value;
  PasswordChanged({required this.value});
}
