import 'package:labolsitadetrabajo/src/domain/repository/UsersRepository.dart';

class GetPerfilUseCase {
  UsersRepository usersRepository;
  GetPerfilUseCase(this.usersRepository);

  run() => usersRepository.getPerfil();
}
