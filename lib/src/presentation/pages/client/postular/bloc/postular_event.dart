part of 'postular_bloc.dart';

abstract class PostularEvent {
  const PostularEvent();
}

class PostularInitEvent extends PostularEvent {}

class FormReset extends PostularEvent {}

class FormSubmit extends PostularEvent {
  final String value;
  const FormSubmit(this.value);
}

class PagoChanged extends PostularEvent {
  final String value;
  const PagoChanged(this.value);
}

class DescripcionChanged extends PostularEvent {
  final String value;
  const DescripcionChanged(this.value);
}
