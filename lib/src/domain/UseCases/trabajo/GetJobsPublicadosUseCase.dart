import 'package:labolsitadetrabajo/src/domain/repository/TrabajoRepository.dart';

class GetJobsPublicadosUseCase {
  Trabajorepository trabajorepository;
  GetJobsPublicadosUseCase(this.trabajorepository);

  run() => trabajorepository.getJobsPublicados();
}
