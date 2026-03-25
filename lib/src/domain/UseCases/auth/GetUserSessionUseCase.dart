import 'package:labolsitadetrabajo/src/domain/repository/AuthRepository.dart';

class Getusersessionusecase {
  Authrepository authrepository;
  Getusersessionusecase(this.authrepository);

  run() => authrepository.getUserSession();
}
