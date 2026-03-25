import 'package:labolsitadetrabajo/src/domain/repository/PropuestaRepository.dart';

class GetMostrarUseCase {
  Propuestarepository propuestarepository;
  GetMostrarUseCase(this.propuestarepository);

  run(int id) => propuestarepository.getmostrar(id);
}
