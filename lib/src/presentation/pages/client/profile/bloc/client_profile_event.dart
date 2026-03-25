part of 'client_profile_bloc.dart';

abstract class ClientProfileEvent {
  const ClientProfileEvent();
}

class GetUserInfoProfile extends ClientProfileEvent {}
