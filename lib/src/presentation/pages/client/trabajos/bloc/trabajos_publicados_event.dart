part of 'trabajos_publicados_bloc.dart';

abstract class TrabajosPublicadosEvent {
  const TrabajosPublicadosEvent();
}

class TrabajosPublicadosInitEvent extends TrabajosPublicadosEvent {}

class TrabajoDelete extends TrabajosPublicadosEvent {
  final int value;
  const TrabajoDelete(this.value);
}

class TrabajoCancel extends TrabajosPublicadosEvent {
  final int value;
  const TrabajoCancel(this.value);
}

class TrabajoCancelConfirm extends TrabajosPublicadosEvent {
  final int value;
  const TrabajoCancelConfirm(this.value);
}
