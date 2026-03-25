import 'dart:io';

import 'package:labolsitadetrabajo/src/domain/repository/UsersRepository.dart';

class PostPublicidadUseCase {
  UsersRepository usersRepository;
  PostPublicidadUseCase(this.usersRepository);

  run(String fecha, File file, String titulo, String link) =>
      usersRepository.postPublicidad(fecha, file, titulo, link);
}
