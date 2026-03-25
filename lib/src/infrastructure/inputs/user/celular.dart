import 'package:formz/formz.dart';

// Define input validation errors
enum CelularError { empty, length, max }

// Extend FormzInput and provide the input type and error type.
class Celular extends FormzInput<String, CelularError> {
  // Call super.pure to represent an unmodified form input.
  const Celular.pure() : super.pure('');

  // Call super.dirty to represent a modified form input.
  const Celular.dirty(String value) : super.dirty(value);

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == CelularError.empty) return "El campo es requerido";
    if (displayError == CelularError.length) return "Minimo de 7 caracteristicas";
    if (displayError == CelularError.max) return "Maximo de 8 caracteristicas";

    return null;
  }

  // Override validator to handle validating a given input value.
  @override
  CelularError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return CelularError.empty;
    if (value.length < 7) return CelularError.length;
    if (value.length > 8) return CelularError.max;
    return null;
  }
}
