import 'package:labolsitadetrabajo/src/domain/repository/TrabajoRepository.dart';

class Getsavejobusecase {
  Trabajorepository trabajorepository;
  Getsavejobusecase(this.trabajorepository);

  run(int id) => trabajorepository.getSaveJob(id);
}
