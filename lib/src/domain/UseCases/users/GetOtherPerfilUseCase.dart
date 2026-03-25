import 'package:labolsitadetrabajo/src/domain/repository/UsersRepository.dart';

class GetOtherPerfilUseCase {
  UsersRepository usersRepository;
  GetOtherPerfilUseCase(this.usersRepository);

  run(int id) => usersRepository.getOtherPerfil(id);
}
