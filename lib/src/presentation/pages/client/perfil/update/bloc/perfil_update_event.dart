part of 'perfil_update_bloc.dart';

abstract class PerfilUpdateEvent {}

class PerfilUpdateInitEvent extends PerfilUpdateEvent {
  final User? user;
  PerfilUpdateInitEvent({required this.user});
}

class UpdateUserSession extends PerfilUpdateEvent {
  final User user;
  UpdateUserSession({required this.user});
}

class NombresChanged extends PerfilUpdateEvent {
  final String value;
  NombresChanged({required this.value});
}

class ApellidosChanged extends PerfilUpdateEvent {
  final String value;
  ApellidosChanged({required this.value});
}

class CiChanged extends PerfilUpdateEvent {
  final String value;
  CiChanged({required this.value});
}

class EmailChanged extends PerfilUpdateEvent {
  final String value;
  EmailChanged({required this.value});
}

class CelularChanged extends PerfilUpdateEvent {
  final String value;
  CelularChanged({required this.value});
}

class PickImage extends PerfilUpdateEvent {}

class TakePhoto extends PerfilUpdateEvent {}

class FormSubmit extends PerfilUpdateEvent {}
