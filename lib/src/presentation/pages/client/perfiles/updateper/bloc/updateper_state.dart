part of 'updateper_bloc.dart';

class UpdateperState extends Equatable {
  final Descripcion descripcion;
  final Resource? response;
  final bool isValid;
  final GlobalKey<FormState>? formkey;
  final Resource? responsehabilidad;
  final List<Datum>? listahab;
  final List<Datum> listhabsel;
  const UpdateperState({
    this.response,
    this.descripcion = const Descripcion.pure(),
    this.isValid = false,
    this.responsehabilidad,
    this.formkey,
    this.listahab,
    this.listhabsel = const [],
  });

  UpdateperState copyWith({
    Resource? response,
    final Resource? responsehabilidad,
    Descripcion? descripcion,
    bool? isValid,
    GlobalKey<FormState>? formkey,
    List<Datum>? listahab,
    List<Datum>? listhabsel,
  }) =>
      UpdateperState(
        response: response ?? this.response,
        isValid: isValid ?? this.isValid,
        descripcion: descripcion ?? this.descripcion,
        formkey: formkey ?? this.formkey,
        listahab: listahab ?? this.listahab,
        listhabsel: listhabsel ?? this.listhabsel,
        responsehabilidad: responsehabilidad ?? this.responsehabilidad,
      );

  @override
  List<Object?> get props =>
      [response, descripcion, formkey, listahab, listhabsel, isValid, responsehabilidad];
}
