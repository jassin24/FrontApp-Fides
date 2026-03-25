import 'package:labolsitadetrabajo/src/domain/repository/TrabajoRepository.dart';

class ValoracionUseCase {
  Trabajorepository trabajorepository;
  ValoracionUseCase(this.trabajorepository);

  run(int id, double comunicacion, double puntualidad, double honestidad) =>
      trabajorepository.valoracion(id, comunicacion, puntualidad, honestidad);
}
