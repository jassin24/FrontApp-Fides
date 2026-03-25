import 'package:labolsitadetrabajo/src/domain/models/Habilidad.dart';
import 'package:labolsitadetrabajo/src/domain/repository/TrabajoRepository.dart';

class Getsearchjobsusecase {
  Trabajorepository trabajorepository;
  Getsearchjobsusecase(this.trabajorepository);

  run(String search, List<Datum> lista, String experiencia, int page) =>
      trabajorepository.getSearchJobs(search, lista, experiencia, page);
}
