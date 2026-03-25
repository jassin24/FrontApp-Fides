import 'package:labolsitadetrabajo/src/domain/UseCases/users/GetOtherPerfilUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/users/GetPerfilUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/users/PostChangePassUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/users/PostPublicidadUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/users/SendEmailResetUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/users/UpdateUserUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/users/UpdateWorkerUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/users/ValidTokUseCase.dart';

class UsersUseCase {
  UpdateUserUseCase update;
  UpdateWorkerUseCase updateworker;
  GetPerfilUseCase getPerfil;
  GetOtherPerfilUseCase getOtherPerfil;
  SendEmailResetUseCase sendEmailResetUseCase;
  ValidTokUseCase validTok;
  PostChangePassUseCase postChangePass;
  PostPublicidadUseCase postPublicidad;

  UsersUseCase({
    required this.update,
    required this.updateworker,
    required this.getPerfil,
    required this.getOtherPerfil,
    required this.sendEmailResetUseCase,
    required this.validTok,
    required this.postChangePass,
    required this.postPublicidad,
  });
}
