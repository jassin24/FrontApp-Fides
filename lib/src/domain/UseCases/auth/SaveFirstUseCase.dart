import 'package:labolsitadetrabajo/src/domain/repository/AuthRepository.dart';

class SaveFirstUseCase {
  Authrepository authrepository;
  SaveFirstUseCase(this.authrepository);

  run() => authrepository.saveFirstUse();
}
