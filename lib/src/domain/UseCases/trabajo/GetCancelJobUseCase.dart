import 'package:labolsitadetrabajo/src/domain/repository/TrabajoRepository.dart';

class GetCancelJobUseCase {
  Trabajorepository trabajorepository;
  GetCancelJobUseCase(this.trabajorepository);

  run(int id) => trabajorepository.getCancel(id);
}
