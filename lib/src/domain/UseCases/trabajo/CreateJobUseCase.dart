import 'package:labolsitadetrabajo/src/domain/models/Habilidad.dart';
import 'package:labolsitadetrabajo/src/domain/models/RecentJobs.dart';
import 'package:labolsitadetrabajo/src/domain/repository/TrabajoRepository.dart';

class CreateJobUseCase {
  Trabajorepository trabajorepository;
  CreateJobUseCase(this.trabajorepository);

  run(Trabajo trabajo, List<Datum> habilidades) => trabajorepository.create(trabajo, habilidades);
}
