part of 'updateper_bloc.dart';

abstract class UpdateperEvent {
  const UpdateperEvent();
}

class FormSubmit extends UpdateperEvent {}

class UpdateperEventInit extends UpdateperEvent {}

class Chargedata extends UpdateperEvent {
  final String value;
  final List<Datum> lista;
  const Chargedata(this.value, this.lista);
}

class DescripcionChanged extends UpdateperEvent {
  final String value;
  const DescripcionChanged(this.value);
}

class Changeselect extends UpdateperEvent {
  final List<Datum> value;
  const Changeselect(this.value);
}
