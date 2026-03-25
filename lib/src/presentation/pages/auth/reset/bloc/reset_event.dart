part of 'reset_bloc.dart';

abstract class ResetEvent {
  const ResetEvent();
}

class EmailChanged extends ResetEvent {
  final String value;
  const EmailChanged(this.value);
}

class PassChanged extends ResetEvent {
  final String value;
  const PassChanged(this.value);
}

class FormSubmit extends ResetEvent {}

class FormOTPSubmit extends ResetEvent {
  final String value;
  const FormOTPSubmit(this.value);
}

class ChangeSubmit extends ResetEvent {}
