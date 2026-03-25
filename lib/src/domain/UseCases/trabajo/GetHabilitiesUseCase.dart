import 'package:labolsitadetrabajo/src/domain/repository/TrabajoRepository.dart';

class Gethabilitiesusecase {
  Trabajorepository trabajorepository;
  Gethabilitiesusecase(this.trabajorepository);

  run() => trabajorepository.getHabilidades();
}
