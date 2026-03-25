part of 'clientadd_bloc.dart';

enum FormStatus { invalid, valid, validating, posting }

class ClientAddState extends Equatable {
  final Encabezado encabezado;
  final Descripcion descripcion;
  final bool isValid;
  final Contactar contactar;
  final Experiencia experiencia;
  final Pago pago;
  final Fecha fecha;
  final Resource? response;
  final Resource? responsehabilidad;
  final List<Datum>? listahab;
  final List<Datum> listhabsel;
  final FormStatus formStatus;
  final GlobalKey<FormState>? formkey;
  const ClientAddState(
      {this.response,
      this.encabezado = const Encabezado.pure(),
      this.isValid = false,
      this.contactar = const Contactar.pure(),
      this.experiencia = const Experiencia.pure(),
      this.pago = const Pago.pure(),
      this.fecha = const Fecha.pure(),
      this.formStatus = FormStatus.invalid,
      this.descripcion = const Descripcion.pure(),
      this.formkey,
      this.responsehabilidad,
      this.listahab,
      this.listhabsel = const []});

  toTrabajo() => Trabajo(
      encabezado: encabezado.value,
      descripcion: descripcion.value,
      fecha_limite: DateTime.parse(fecha.value),
      experiencia: int.parse(experiencia.value),
      contactar: int.parse(contactar.value),
      pago: double.parse(pago.value));

  ClientAddState copyWith({
    FormStatus? formStatus,
    Encabezado? encabezado,
    bool? isValid,
    Descripcion? descripcion,
    Contactar? contactar,
    Experiencia? experiencia,
    Pago? pago,
    Fecha? fecha,
    Resource? response,
    final Resource? responsehabilidad,
    List<Datum>? listahab,
    List<Datum>? listhabsel,
    GlobalKey<FormState>? formkey,
  }) =>
      ClientAddState(
        formStatus: formStatus ?? this.formStatus,
        encabezado: encabezado ?? this.encabezado,
        isValid: isValid ?? this.isValid,
        descripcion: descripcion ?? this.descripcion,
        contactar: contactar ?? this.contactar,
        experiencia: experiencia ?? this.experiencia,
        pago: pago ?? this.pago,
        fecha: fecha ?? this.fecha,
        response: response ?? this.response,
        responsehabilidad: responsehabilidad ?? this.responsehabilidad,
        listahab: listahab ?? this.listahab,
        listhabsel: listhabsel ?? this.listhabsel,
        formkey: formkey,
      );

  @override
  List<Object?> get props => [
        formStatus,
        encabezado,
        isValid,
        descripcion,
        contactar,
        experiencia,
        pago,
        fecha,
        response,
        responsehabilidad,
        listahab,
        listhabsel
      ];
}
