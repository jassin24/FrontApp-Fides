import 'package:labolsitadetrabajo/src/domain/repository/AuthRepository.dart';

class Logoutusecase {
  Authrepository authrepository;
  Logoutusecase(this.authrepository);

  run() => authrepository.logout();
}
