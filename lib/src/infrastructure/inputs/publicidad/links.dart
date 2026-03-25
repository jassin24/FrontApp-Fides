import 'package:formz/formz.dart';

// Define input validation errors
enum LinkError { empty, length, max }

// Extend FormzInput and provide the input type and error type.
class Link extends FormzInput<String, LinkError> {
  // Call super.pure to represent an unmodified form input.
  const Link.pure() : super.pure('');

  // Call super.dirty to represent a modified form input.
  const Link.dirty(String value) : super.dirty(value);

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == LinkError.empty) return "El campo es requerido";
    if (displayError == LinkError.length) return "Minimo de 4 caracteristicas";
    if (displayError == LinkError.max) return "Maximo de 150 caracteristicas";

    return null;
  }

  // Override validator to handle validating a given input value.
  @override
  LinkError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return LinkError.empty;
    if (value.length < 4) return LinkError.length;
    if (value.length > 150) return LinkError.max;
    return null;
  }
}
