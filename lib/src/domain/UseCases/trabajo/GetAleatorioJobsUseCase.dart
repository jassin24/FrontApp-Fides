import 'package:labolsitadetrabajo/src/domain/repository/TrabajoRepository.dart';

class Getaleatoriojobsusecase {
  Trabajorepository trabajorepository;
  Getaleatoriojobsusecase(this.trabajorepository);

  run() => trabajorepository.getAleatorioJobs();
}
