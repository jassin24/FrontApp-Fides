import 'package:labolsitadetrabajo/src/domain/repository/TrabajoRepository.dart';

class Getproxvencerusecase {
  Trabajorepository trabajorepository;
  Getproxvencerusecase(this.trabajorepository);

  run() => trabajorepository.getProxVencer();
}
