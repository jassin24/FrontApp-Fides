import 'package:formz/formz.dart';

// Define input validation errors
enum ContactarError { empty, length, format }

// Extend FormzInput and provide the input type and error type.
class Contactar extends FormzInput<String, ContactarError> {
  final int max = 100;
  final int min = 3;
  // Call super.pure to represent an unmodified form input.
  const Contactar.pure() : super.pure('');

  // Call super.dirty to represent a modified form input.
  const Contactar.dirty(String value) : super.dirty(value);

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == ContactarError.empty) return "El campo es requerido";
    if (displayError == ContactarError.format) return "El valor ingresado debe ser un número";
    if (displayError == ContactarError.length) return "Debe escoger una opción";

    return null;
  }

  // Override validator to handle validating a given input value.
  @override
  ContactarError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return ContactarError.empty;
    if (double.tryParse(value) == null) return ContactarError.format;
    if (int.parse(value) < 0 || int.parse(value) > 1) return ContactarError.length;
    return null;
  }
}
