import 'package:labolsitadetrabajo/src/domain/repository/UsersRepository.dart';

class ValidTokUseCase {
  UsersRepository usersRepository;
  ValidTokUseCase(this.usersRepository);

  run(String email, String tok) => usersRepository.postValid(email, tok);
}
