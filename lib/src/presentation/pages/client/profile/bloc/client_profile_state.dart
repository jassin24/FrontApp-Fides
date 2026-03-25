part of 'client_profile_bloc.dart';

class ClientProfileState extends Equatable {
  final User? user;
  const ClientProfileState({this.user});

  ClientProfileState copyWith({User? user}) {
    return ClientProfileState(user: user);
  }

  @override
  List<Object?> get props => [user];
}
