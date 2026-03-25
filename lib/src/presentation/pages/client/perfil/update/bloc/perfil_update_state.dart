part of 'perfil_update_bloc.dart';

class PerfilUpdateState extends Equatable {
  final int id;
  final bool isValid;
  final Nombres nombres;
  final Apellidos apellidos;
  final Celular celular;
  final Email email;
  final Ci ci;
  final Resource? response;
  final File? image;
  final GlobalKey<FormState>? formKey;
  const PerfilUpdateState({
    this.id = 0,
    this.isValid = false,
    this.nombres = const Nombres.pure(),
    this.apellidos = const Apellidos.pure(),
    this.celular = const Celular.pure(),
    this.email = const Email.pure(),
    this.ci = const Ci.pure(),
    this.response,
    this.image,
    this.formKey,
  });

  toUser() => User(
        nombres: nombres.value,
        apellidos: apellidos.value,
        celular: celular.value,
        email: email.value,
        ci: ci.value,
      );

  PerfilUpdateState copyWith({
    bool? isValid,
    int? id,
    Nombres? nombres,
    Apellidos? apellidos,
    Celular? celular,
    Email? email,
    Ci? ci,
    File? image,
    GlobalKey<FormState>? formKey,
    Resource? response,
  }) {
    return PerfilUpdateState(
      id: id ?? this.id,
      isValid: isValid ?? this.isValid,
      nombres: nombres ?? this.nombres,
      apellidos: apellidos ?? this.apellidos,
      celular: celular ?? this.celular,
      email: email ?? this.email,
      ci: ci ?? this.ci,
      image: image ?? this.image,
      formKey: formKey,
      response: response,
    );
  }

  @override
  List<Object?> get props =>
      [isValid, id, nombres, apellidos, celular, email, ci, image, formKey, response];
}
