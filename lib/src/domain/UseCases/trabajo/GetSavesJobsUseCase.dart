import 'package:labolsitadetrabajo/src/domain/repository/TrabajoRepository.dart';

class Getsavesjobsusecase {
  Trabajorepository trabajorepository;
  Getsavesjobsusecase(this.trabajorepository);

  run() => trabajorepository.getSavesJobs();
}
