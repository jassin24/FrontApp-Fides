import 'package:equatable/equatable.dart';
import 'package:labolsitadetrabajo/src/domain/models/User.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';
import 'package:labolsitadetrabajo/src/infrastructure/inputs/inputs.dart';

enum FormStatus { invalid, valid, validating, posting }

class RegisterState extends Equatable {
  final Nombres nombres;
  final Apellidos apellidos;
  final Email email;
  final Celular celular;
  final Ci ci;
  final Password clave;
  final bool isValid;
  final FormStatus formStatus;
  final Resource? response;

  const RegisterState({
    this.nombres = const Nombres.pure(),
    this.apellidos = const Apellidos.pure(),
    this.email = const Email.pure(),
    this.celular = const Celular.pure(),
    this.ci = const Ci.pure(),
    this.clave = const Password.pure(),
    this.formStatus = FormStatus.invalid,
    this.isValid = false,
    this.response,
  });

  toUser() => User(
      nombres: nombres.value,
      apellidos: apellidos.value,
      ci: ci.value,
      celular: celular.value,
      email: email.value,
      clave: clave.value);

  RegisterState copyWith({
    Nombres? nombres,
    Apellidos? apellidos,
    Ci? ci,
    Celular? celular,
    Email? email,
    Password? clave,
    FormStatus? formStatus,
    Resource? response,
    bool? isValid,
  }) =>
      RegisterState(
        formStatus: formStatus ?? this.formStatus,
        email: email ?? this.email,
        isValid: isValid ?? this.isValid,
        clave: clave ?? this.clave,
        nombres: nombres ?? this.nombres,
        apellidos: apellidos ?? this.apellidos,
        ci: ci ?? this.ci,
        celular: celular ?? this.celular,
        response: response ?? this.response,
      );

  @override
  List<Object?> get props =>
      [nombres, apellidos, ci, celular, email, clave, isValid, formStatus, response];
}
