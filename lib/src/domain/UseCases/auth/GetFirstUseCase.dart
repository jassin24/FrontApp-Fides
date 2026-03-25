import 'package:labolsitadetrabajo/src/domain/repository/AuthRepository.dart';

class GetFirstUseCase {
  Authrepository authrepository;
  GetFirstUseCase(this.authrepository);

  run() => authrepository.getFirstUse();
}
