part of 'clientadd_bloc.dart';

abstract class ClientAddEvent {
  const ClientAddEvent();
}

class ClientAddInitEvent extends ClientAddEvent {}

class FormSubmit extends ClientAddEvent {}

class EncabezadoChanged extends ClientAddEvent {
  final String value;
  const EncabezadoChanged(this.value);
}

class DescripcionChanged extends ClientAddEvent {
  final String value;
  const DescripcionChanged(this.value);
}

class FechaChanged extends ClientAddEvent {
  final String value;
  const FechaChanged(this.value);
}

class ContactarChanged extends ClientAddEvent {
  final String value;
  const ContactarChanged(this.value);
}

class ExperienciaChanged extends ClientAddEvent {
  final String value;
  const ExperienciaChanged(this.value);
}

class PagoChanged extends ClientAddEvent {
  final String value;
  const PagoChanged(this.value);
}

class Changeselect extends ClientAddEvent {
  final List<Datum> value;
  const Changeselect(this.value);
}
