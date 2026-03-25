import 'package:labolsitadetrabajo/src/domain/repository/PropuestaRepository.dart';

class CreatePropuestaUseCase {
  Propuestarepository propuestarepository;
  CreatePropuestaUseCase(this.propuestarepository);

  run(String descripcion, String pago, int id) => propuestarepository.create(descripcion, pago, id);
}
