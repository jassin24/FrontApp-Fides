import 'package:labolsitadetrabajo/src/domain/repository/TrabajoRepository.dart';

class GetJobsAsignadosUseCase {
  Trabajorepository trabajorepository;
  GetJobsAsignadosUseCase(this.trabajorepository);

  run() => trabajorepository.getJobsAsignados();
}
