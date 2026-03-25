import 'package:formz/formz.dart';

// Define input validation errors
enum NombresError { empty, length, max }

// Extend FormzInput and provide the input type and error type.
class Nombres extends FormzInput<String, NombresError> {
  // Call super.pure to represent an unmodified form input.
  const Nombres.pure() : super.pure('');

  // Call super.dirty to represent a modified form input.
  const Nombres.dirty(String value) : super.dirty(value);

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == NombresError.empty) return "El campo es requerido";
    if (displayError == NombresError.length) return "Minimo de 4 caracteristicas";
    if (displayError == NombresError.max) return "Maximo de 50 caracteristicas";

    return null;
  }

  // Override validator to handle validating a given input value.
  @override
  NombresError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return NombresError.empty;
    if (value.length < 4) return NombresError.length;
    if (value.length > 50) return NombresError.max;
    return null;
  }
}
