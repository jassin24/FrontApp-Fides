import 'package:formz/formz.dart';

// Define input validation errors
enum ExperienciaError { empty, length, format }

// Extend FormzInput and provide the input type and error type.
class Experiencia extends FormzInput<String, ExperienciaError> {
  // Call super.pure to represent an unmodified form input.
  const Experiencia.pure() : super.pure('');

  // Call super.dirty to represent a modified form input.
  const Experiencia.dirty(String value) : super.dirty(value);

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == ExperienciaError.empty) return "El campo es requerido";
    if (displayError == ExperienciaError.format) return "El valor ingresado debe ser un número";
    if (displayError == ExperienciaError.length) return "Debe escoger una opción";

    return null;
  }

  // Override validator to handle validating a given input value.
  @override
  ExperienciaError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return ExperienciaError.empty;
    if (double.tryParse(value) == null) return ExperienciaError.format;
    if (int.parse(value) < 0 || int.parse(value) > 1) return ExperienciaError.length;
    return null;
  }
}
