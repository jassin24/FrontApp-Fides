import 'package:labolsitadetrabajo/src/domain/repository/AuthRepository.dart';

class Loginusecase {
  Authrepository repository;
  Loginusecase(this.repository);
  run(String email, String password) => repository.login(email, password);
}
