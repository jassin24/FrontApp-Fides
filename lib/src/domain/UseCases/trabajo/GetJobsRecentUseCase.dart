import 'package:labolsitadetrabajo/src/domain/repository/TrabajoRepository.dart';

class Getjobsrecentusecase {
  Trabajorepository trabajorepository;
  Getjobsrecentusecase(this.trabajorepository);

  run() => trabajorepository.getJobsRecent();
}
