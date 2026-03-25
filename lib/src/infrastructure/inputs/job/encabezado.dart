import 'package:formz/formz.dart';

// Define input validation errors
enum EncabezadoError { empty, length, max }

// Extend FormzInput and provide the input type and error type.
class Encabezado extends FormzInput<String, EncabezadoError> {
  final int max = 100;
  final int min = 3;
  // Call super.pure to represent an unmodified form input.
  const Encabezado.pure() : super.pure('');

  // Call super.dirty to represent a modified form input.
  const Encabezado.dirty(String value) : super.dirty(value);

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == EncabezadoError.empty) return "El campo es requerido";
    if (displayError == EncabezadoError.length) return "Minimo de $min caracteristicas";
    if (displayError == EncabezadoError.max) return "Maximo de $max caracteristicas";

    return null;
  }

  // Override validator to handle validating a given input value.
  @override
  EncabezadoError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return EncabezadoError.empty;
    if (value.length < min) return EncabezadoError.length;
    if (value.length > max) return EncabezadoError.max;
    return null;
  }
}
