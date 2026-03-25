part of 'perfil_info_bloc.dart';

class PerfilInfoState extends Equatable {
  final User? user;
  const PerfilInfoState({this.user});

  PerfilInfoState copyWith({User? user}) {
    return PerfilInfoState(user: user);
  }

  @override
  List<Object?> get props => [user];
}
