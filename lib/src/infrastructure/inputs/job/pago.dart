import 'package:formz/formz.dart';

// Define input validation errors
enum PagoError { empty, length, max, format }

// Extend FormzInput and provide the input type and error type.
class Pago extends FormzInput<String, PagoError> {
  final int max = 900000;
  final int min = 10;
  // Call super.pure to represent an unmodified form input.
  const Pago.pure() : super.pure('');

  // Call super.dirty to represent a modified form input.
  const Pago.dirty(String value) : super.dirty(value);

  String? get errorMessage {
    if (isValid || isPure) return null;
    if (displayError == PagoError.empty) return "El campo es requerido";
    if (displayError == PagoError.format) return "El valor ingresado debe ser un número";
    if (displayError == PagoError.length) return "El pago debe ser un mínimo $min";
    if (displayError == PagoError.max) return "El pago debe ser un máximo de $max";

    return null;
  }

  // Override validator to handle validating a given input value.
  @override
  PagoError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return PagoError.empty;
    if (double.tryParse(value) == null) return PagoError.format;
    if (double.parse(value) < min) return PagoError.length;
    if (double.parse(value) > max) return PagoError.max;
    return null;
  }
}
