part of 'publicidad_bloc.dart';

enum FormStatus { invalid, valid, validating, posting }

class PublicidadState extends Equatable {
  final Resource? response;
  final Fecha fecha;
  final Link titulo;
  final Link link;
  final FormStatus formStatus;
  final File? image;
  final bool isValid;
  const PublicidadState({
    this.response,
    this.formStatus = FormStatus.invalid,
    this.fecha = const Fecha.pure(),
    this.titulo = const Link.pure(),
    this.link = const Link.pure(),
    this.image,
    this.isValid = false,
  });
  PublicidadState copyWith({
    FormStatus? formStatus,
    Fecha? fecha,
    Link? titulo,
    Link? link,
    File? image,
    Resource? response,
    bool? isValid,
  }) =>
      PublicidadState(
        formStatus: formStatus ?? this.formStatus,
        fecha: fecha ?? this.fecha,
        titulo: titulo ?? this.titulo,
        link: link ?? this.link,
        response: response ?? this.response,
        image: image ?? this.image,
        isValid: isValid ?? this.isValid,
      );

  @override
  List<Object?> get props => [response, fecha, titulo, link, formStatus, image, isValid];
}
