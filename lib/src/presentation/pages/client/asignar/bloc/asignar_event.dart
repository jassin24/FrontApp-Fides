part of 'asignar_bloc.dart';

abstract class AsignarEvent {
  const AsignarEvent();
}

class AsignarInitEvent extends AsignarEvent {
  final int value;
  const AsignarInitEvent(this.value);
}

class AsignarTrabajo extends AsignarEvent {
  final int idtrabajo;
  final int idusuario;
  const AsignarTrabajo(this.idtrabajo, this.idusuario);
}
