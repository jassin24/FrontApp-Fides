import 'package:labolsitadetrabajo/src/domain/models/AuthResponse.dart';

abstract class RegisterEvent {}

class RegisterInitEvent extends RegisterEvent {}

class SaveUserSession extends RegisterEvent {
  final AuthResponse authResponse;
  SaveUserSession({required this.authResponse});
}

class FormSubmit extends RegisterEvent {}

class FormReset extends RegisterEvent {}

class EmailChanged extends RegisterEvent {
  final String value;
  EmailChanged({required this.value});
}

class NombresChanged extends RegisterEvent {
  final String value;
  NombresChanged({required this.value});
}

class ApellidosChanged extends RegisterEvent {
  final String value;
  ApellidosChanged({required this.value});
}

class CiChanged extends RegisterEvent {
  final String value;
  CiChanged({required this.value});
}

class CelularChanged extends RegisterEvent {
  final String value;
  CelularChanged({required this.value});
}

class PasswordChanged extends RegisterEvent {
  final String value;
  PasswordChanged({required this.value});
}
