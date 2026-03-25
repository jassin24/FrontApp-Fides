import 'package:equatable/equatable.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';
import 'package:labolsitadetrabajo/src/infrastructure/inputs/inputs.dart';

enum FormStatus { invalid, valid, validating, posting }

class Loginstate extends Equatable {
  final Email email;
  final Password clave;
  final FormStatus formStatus;
  final bool isValid;
  final Resource? response;
  final bool? isfirst;

  const Loginstate({
    this.email = const Email.pure(),
    this.clave = const Password.pure(),
    this.formStatus = FormStatus.invalid,
    this.isValid = false,
    this.response,
    this.isfirst = true,
  });

  Loginstate copyWith({
    Email? email,
    Password? clave,
    FormStatus? formStatus,
    Resource? response,
    bool? isValid,
    bool? isfirst,
  }) =>
      Loginstate(
        formStatus: formStatus ?? this.formStatus,
        email: email ?? this.email,
        isValid: isValid ?? this.isValid,
        clave: clave ?? this.clave,
        response: response ?? this.response,
        isfirst: isfirst ?? this.isfirst,
      );

  @override
  List<Object?> get props => [email, clave, isValid, formStatus, response, isfirst];
}
