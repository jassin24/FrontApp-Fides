import 'package:labolsitadetrabajo/src/domain/UseCases/propuestas/CreatePropuestaUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/propuestas/GetMostrarUseCase.dart';

class PropuestasUseCase {
  CreatePropuestaUseCase create;
  GetMostrarUseCase getmostrar;

  PropuestasUseCase({
    required this.create,
    required this.getmostrar,
  });
}
