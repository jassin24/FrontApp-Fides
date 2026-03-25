import 'package:labolsitadetrabajo/src/domain/repository/UsersRepository.dart';

class SendEmailResetUseCase {
  UsersRepository usersRepository;
  SendEmailResetUseCase(this.usersRepository);

  run(String email) => usersRepository.postReset(email);
}
