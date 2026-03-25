import 'package:labolsitadetrabajo/src/domain/repository/TrabajoRepository.dart';

class Trabajoasignarusecase {
  Trabajorepository trabajorepository;
  Trabajoasignarusecase(this.trabajorepository);

  run(int idtrabajo, int iduser) => trabajorepository.postasignar(idtrabajo, iduser);
}
