import 'package:formz/formz.dart';

// Define input validation errors
enum FechaError { empty, format }

// Extend FormzInput and provide the input type and error type.
class Fecha extends FormzInput<String, FechaError> {
  // Call super.pure to represent an unmodified form input.
  const Fecha.pure() : super.pure('');

  // Call super.dirty to represent a modified form input.
  const Fecha.dirty(String value) : super.dirty(value);

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == FechaError.empty) return "El campo es requerido";
    if (displayError == FechaError.format) return "El valor ingresado debe ser una fecha";

    return null;
  }

  // Override validator to handle validating a given input value.
  @override
  FechaError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return FechaError.empty;
    if (DateTime.tryParse(value) == null) return FechaError.format;
    return null;
  }
}
