part of 'perfiles_bloc.dart';

enum FormStatus { invalid, valid, validating, posting }

class PerfilesState extends Equatable {
  final User? user;
  final User? otheruser;
  final FormStatus formStatus;
  final int? indice;
  final Empleador? empleador;
  final Trabajador? trabajador;
  const PerfilesState({
    this.user,
    this.otheruser,
    this.indice = 0,
    this.empleador,
    this.trabajador,
    this.formStatus = FormStatus.invalid,
  });

  PerfilesState copyWith({
    User? user,
    User? otheruser,
    int? indice,
    Empleador? empleador,
    Trabajador? trabajador,
    FormStatus? formStatus,
  }) {
    return PerfilesState(
      user: user ?? this.user,
      otheruser: otheruser ?? this.otheruser,
      indice: indice ?? this.indice,
      empleador: empleador ?? this.empleador,
      trabajador: trabajador ?? this.trabajador,
      formStatus: formStatus ?? this.formStatus,
    );
  }

  @override
  List<Object?> get props => [user, otheruser, indice, empleador, trabajador, formStatus];
}
