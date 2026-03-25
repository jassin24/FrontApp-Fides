import 'package:labolsitadetrabajo/src/domain/repository/TrabajoRepository.dart';

class GetConfirmCancelJobUseCase {
  Trabajorepository trabajorepository;
  GetConfirmCancelJobUseCase(this.trabajorepository);

  run(int id) => trabajorepository.getCancelConfirmacion(id);
}
