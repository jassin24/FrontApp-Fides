part of 'asignaciones_bloc.dart';

abstract class AsignacionesEvent {
  const AsignacionesEvent();
}

class TrabajosAsignadosInitEvent extends AsignacionesEvent {}

class TrabajoFinalizado extends AsignacionesEvent {
  final int value;
  const TrabajoFinalizado(this.value);
}
