part of 'publicidad_bloc.dart';

abstract class PublicidadEvent {
  const PublicidadEvent();
}

class FormSubmit extends PublicidadEvent {}

class ResetForm extends PublicidadEvent {}

class FechaChanged extends PublicidadEvent {
  final String value;
  const FechaChanged(this.value);
}

class LinkChanged extends PublicidadEvent {
  final String value;
  const LinkChanged(this.value);
}

class TituloChanged extends PublicidadEvent {
  final String value;
  const TituloChanged(this.value);
}

class PickImage extends PublicidadEvent {}

class TakePhoto extends PublicidadEvent {}
