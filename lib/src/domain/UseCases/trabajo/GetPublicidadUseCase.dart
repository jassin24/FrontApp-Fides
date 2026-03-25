import 'package:labolsitadetrabajo/src/domain/repository/TrabajoRepository.dart';

class Getpublicidadusecase {
  Trabajorepository trabajorepository;
  Getpublicidadusecase(this.trabajorepository);

  run() => trabajorepository.getPubliactiva();
}
