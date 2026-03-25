part of 'perfiles_bloc.dart';

abstract class PerfilesEvent {
  const PerfilesEvent();
}

class GetUserInfoPerfil extends PerfilesEvent {}

class GetPerfilJob extends PerfilesEvent {}

class GetOtherPerfil extends PerfilesEvent {
  final int value;
  GetOtherPerfil({required this.value});
}

class ChangeIndice extends PerfilesEvent {
  final int value;
  ChangeIndice({required this.value});
}
