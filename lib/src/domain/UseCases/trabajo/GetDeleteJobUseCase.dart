import 'package:labolsitadetrabajo/src/domain/repository/TrabajoRepository.dart';

class Getdeletejobusecase {
  Trabajorepository trabajorepository;
  Getdeletejobusecase(this.trabajorepository);

  run(int id) => trabajorepository.getDeleteJob(id);
}
