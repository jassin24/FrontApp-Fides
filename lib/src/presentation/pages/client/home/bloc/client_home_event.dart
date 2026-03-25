part of 'client_home_bloc.dart';

abstract class ClientHomeEvent {
  const ClientHomeEvent();
}

class ClientHomeInitEvent extends ClientHomeEvent {}

class Logout extends ClientHomeEvent {}

class Savejob extends ClientHomeEvent {
  final int value;
  const Savejob(this.value);
}

class ActualizaInfo extends ClientHomeEvent {}
