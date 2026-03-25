import 'package:labolsitadetrabajo/src/domain/models/AuthResponse.dart';
import 'package:labolsitadetrabajo/src/domain/repository/AuthRepository.dart';

class Saveusersessionusecase {
  Authrepository authrepository;
  Saveusersessionusecase(this.authrepository);

  run(AuthResponse authResponse) => authrepository.saveUserSession(authResponse);
}
