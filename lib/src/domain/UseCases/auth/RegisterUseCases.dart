import 'package:labolsitadetrabajo/src/domain/models/User.dart';
import 'package:labolsitadetrabajo/src/domain/repository/AuthRepository.dart';

class Registerusecases {
  Authrepository authrepository;

  Registerusecases(this.authrepository);

  run(User user) => authrepository.register(user);
}
