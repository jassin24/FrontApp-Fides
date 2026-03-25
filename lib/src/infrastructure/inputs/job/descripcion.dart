import 'package:formz/formz.dart';

// Define input validation errors
enum DescripcionError { empty, length, max }

// Extend FormzInput and provide the input type and error type.
class Descripcion extends FormzInput<String, DescripcionError> {
  final int max = 500;
  final int min = 10;
  // Call super.pure to represent an unmodified form input.
  const Descripcion.pure() : super.pure('');

  // Call super.dirty to represent a modified form input.
  const Descripcion.dirty(String value) : super.dirty(value);

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == DescripcionError.empty) return "El campo es requerido";
    if (displayError == DescripcionError.length) return "Minimo de $min caracteristicas";
    if (displayError == DescripcionError.max) return "Maximo de $max caracteristicas";

    return null;
  }

  // Override validator to handle validating a given input value.
  @override
  DescripcionError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return DescripcionError.empty;
    if (value.length < min) return DescripcionError.length;
    if (value.length > max) return DescripcionError.max;
    return null;
  }
}
