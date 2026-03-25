part of 'valoracion_bloc.dart';

abstract class ValoracionEvent {
  const ValoracionEvent();
}

class FormSubmit extends ValoracionEvent {
  final int id;
  final double comunicacion;
  final double puntualidad;
  final double honestidad;
  const FormSubmit(this.id, this.comunicacion, this.puntualidad, this.honestidad);
}
