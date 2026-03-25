import 'package:formz/formz.dart';

// Define input validation errors
enum CiError { empty, length, max }

// Extend FormzInput and provide the input type and error type.
class Ci extends FormzInput<String, CiError> {
  // Call super.pure to represent an unmodified form input.
  const Ci.pure() : super.pure('');

  // Call super.dirty to represent a modified form input.
  const Ci.dirty(String value) : super.dirty(value);

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == CiError.empty) return "El campo es requerido";
    if (displayError == CiError.length) return "Minimo de 7 caracteristicas";
    if (displayError == CiError.max) return "Maximo de 12 caracteristicas";

    return null;
  }

  // Override validator to handle validating a given input value.
  @override
  CiError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return CiError.empty;
    if (value.length < 7) return CiError.length;
    if (value.length > 12) return CiError.max;
    return null;
  }
}
