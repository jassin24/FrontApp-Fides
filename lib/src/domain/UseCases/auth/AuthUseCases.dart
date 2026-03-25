import 'package:labolsitadetrabajo/src/domain/UseCases/auth/GetFirstUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/auth/GetUserSessionUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/auth/LoginUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/auth/LogoutUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/auth/RegisterUseCases.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/auth/SaveFirstUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/auth/SaveUserSessionUseCase.dart';

class Authusecases {
  Loginusecase login;
  Registerusecases register;
  Saveusersessionusecase saveusersession;
  Getusersessionusecase getusersession;
  Logoutusecase logout;
  SaveFirstUseCase saveFirst;
  GetFirstUseCase getFirst;

  Authusecases({
    required this.login,
    required this.register,
    required this.getusersession,
    required this.saveusersession,
    required this.logout,
    required this.saveFirst,
    required this.getFirst,
  });
}
