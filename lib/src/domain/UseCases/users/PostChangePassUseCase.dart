import 'package:labolsitadetrabajo/src/domain/repository/UsersRepository.dart';

class PostChangePassUseCase {
  UsersRepository usersRepository;
  PostChangePassUseCase(this.usersRepository);

  run(String email, String tok, String pass) => usersRepository.postresetPass(email, tok, pass);
}
