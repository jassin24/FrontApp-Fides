import 'package:labolsitadetrabajo/src/domain/models/Habilidad.dart';
import 'package:labolsitadetrabajo/src/domain/repository/UsersRepository.dart';

class UpdateWorkerUseCase {
  UsersRepository usersRepository;
  UpdateWorkerUseCase(this.usersRepository);

  run(String descripcion, List<Datum> lista) => usersRepository.updateworker(descripcion, lista);
}
