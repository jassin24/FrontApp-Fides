part of 'postular_bloc.dart';

enum FormStatus { enviado, valido, invalido }

class PostularState extends Equatable {
  final Descripcion descripcion;
  final bool isValid;
  final Pago pago;
  final Resource? response;
  final FormStatus formStatus;
  final GlobalKey<FormState>? formkey;
  const PostularState({
    this.response,
    this.isValid = false,
    this.pago = const Pago.pure(),
    this.formStatus = FormStatus.invalido,
    this.descripcion = const Descripcion.pure(),
    this.formkey,
  });

  PostularState copyWith({
    FormStatus? formStatus,
    bool? isValid,
    Descripcion? descripcion,
    Pago? pago,
    Resource? response,
    GlobalKey<FormState>? formkey,
  }) =>
      PostularState(
        formStatus: formStatus ?? this.formStatus,
        isValid: isValid ?? this.isValid,
        descripcion: descripcion ?? this.descripcion,
        pago: pago ?? this.pago,
        response: response ?? this.response,
        formkey: formkey,
      );

  @override
  List<Object?> get props => [formStatus, isValid, descripcion, pago, response, formkey];
}
