import 'package:labolsitadetrabajo/src/domain/repository/TrabajoRepository.dart';

class CompletadoJobUseCase {
  Trabajorepository trabajorepository;
  CompletadoJobUseCase(this.trabajorepository);

  run(int id) => trabajorepository.completadoJob(id);
}
