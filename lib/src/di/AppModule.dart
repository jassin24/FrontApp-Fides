import 'package:injectable/injectable.dart';
import 'package:labolsitadetrabajo/src/data/dataSource/local/SharedPref.dart';
import 'package:labolsitadetrabajo/src/data/dataSource/remote/services/AuthService.dart';
import 'package:labolsitadetrabajo/src/data/dataSource/remote/services/PropuestasService.dart';
import 'package:labolsitadetrabajo/src/data/dataSource/remote/services/TrabajoService.dart';
import 'package:labolsitadetrabajo/src/data/dataSource/remote/services/UsersService.dart';
import 'package:labolsitadetrabajo/src/data/repository/PropuestaRepositoryImpl.dart';
import 'package:labolsitadetrabajo/src/data/repository/TrabajoRepositoryImpl.dart';
import 'package:labolsitadetrabajo/src/data/repository/UserRepositoryImpl.dart';
import 'package:labolsitadetrabajo/src/data/repository/authRepositoryImpl.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/auth/AuthUseCases.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/auth/GetFirstUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/auth/GetUserSessionUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/auth/LoginUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/auth/LogoutUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/auth/RegisterUseCases.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/auth/SaveFirstUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/auth/SaveUserSessionUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/propuestas/CreatePropuestaUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/propuestas/GetMostrarUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/propuestas/PropuestasUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/CompletadoJobUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/CreateJobUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetAleatorioJobsUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetCancelJobUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetConfirmCancelJobUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetDeleteJobUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetHabilitiesUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetJobsAsignadosUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetJobsPublicadosUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetJobsRecentUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetProxVencerUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetPublicidadUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetSaveJobUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetSavesJobsUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/GetSearchJobsUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/TrabajoAsignarUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/TrabajosUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/ValoracionUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/users/GetOtherPerfilUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/users/GetPerfilUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/users/PostChangePassUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/users/PostPublicidadUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/users/SendEmailResetUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/users/UpdateUserUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/users/UpdateWorkerUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/users/UsersUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/users/ValidTokUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/models/AuthResponse.dart';
import 'package:labolsitadetrabajo/src/domain/repository/AuthRepository.dart';
import 'package:labolsitadetrabajo/src/domain/repository/PropuestaRepository.dart';
import 'package:labolsitadetrabajo/src/domain/repository/TrabajoRepository.dart';
import 'package:labolsitadetrabajo/src/domain/repository/UsersRepository.dart';

@module
abstract class AppModule {
  @injectable
  SharedPref get sharedpref => SharedPref();

  @injectable
  Future<String> get token async {
    String token = '';
    final userSession = await sharedpref.read('user');
    if (userSession != null) {
      AuthResponse authResponse = AuthResponse.fromJson(userSession);
      token = authResponse.token;
    }
    return token;
  }

  @injectable
  Authservice get authservice => Authservice();

  @injectable
  UsersService get usersService => UsersService(token);

  @injectable
  TrabajoService get trabajoService => TrabajoService(token);

  @injectable
  PropuestasService get propuestasService => PropuestasService(token);

  @injectable
  Authrepository get authrepository => Authrepositoryimplementation(authservice, sharedpref);

  @injectable
  UsersRepository get usersRepository => UserRepositoryImpl(usersService);

  @injectable
  Trabajorepository get trabajorepository => TrabajoRepositoryImpl(trabajoService);

  @injectable
  Propuestarepository get propuestarepository => PropuestaRepositoryImpl(propuestasService);

  @injectable
  Authusecases get authusecases => Authusecases(
        login: Loginusecase(authrepository),
        register: Registerusecases(authrepository),
        saveusersession: Saveusersessionusecase(authrepository),
        getusersession: Getusersessionusecase(authrepository),
        logout: Logoutusecase(authrepository),
        getFirst: GetFirstUseCase(authrepository),
        saveFirst: SaveFirstUseCase(authrepository),
      );

  @injectable
  UsersUseCase get usersUseCase => UsersUseCase(
        update: UpdateUserUseCase(usersRepository),
        updateworker: UpdateWorkerUseCase(usersRepository),
        getPerfil: GetPerfilUseCase(usersRepository),
        getOtherPerfil: GetOtherPerfilUseCase(usersRepository),
        sendEmailResetUseCase: SendEmailResetUseCase(usersRepository),
        validTok: ValidTokUseCase(usersRepository),
        postChangePass: PostChangePassUseCase(usersRepository),
        postPublicidad: PostPublicidadUseCase(usersRepository),
      );

  @injectable
  TrabajosUseCase get trabajosUseCase => TrabajosUseCase(
        create: CreateJobUseCase(trabajorepository),
        gethabilities: Gethabilitiesusecase(trabajorepository),
        getjobsrecent: Getjobsrecentusecase(trabajorepository),
        getproxvencer: Getproxvencerusecase(trabajorepository),
        getpublicidad: Getpublicidadusecase(trabajorepository),
        getsavejob: Getsavejobusecase(trabajorepository),
        getsearchjobs: Getsearchjobsusecase(trabajorepository),
        getsavesjobs: Getsavesjobsusecase(trabajorepository),
        getaleatoriojob: Getaleatoriojobsusecase(trabajorepository),
        getJobsPublicados: GetJobsPublicadosUseCase(trabajorepository),
        getdeletejob: Getdeletejobusecase(trabajorepository),
        trabajoasignar: Trabajoasignarusecase(trabajorepository),
        getJobsAsignados: GetJobsAsignadosUseCase(trabajorepository),
        completadoJob: CompletadoJobUseCase(trabajorepository),
        valoracion: ValoracionUseCase(trabajorepository),
        getCancelJob: GetCancelJobUseCase(trabajorepository),
        getConfirmCancelJob: GetConfirmCancelJobUseCase(trabajorepository),
      );

  @injectable
  PropuestasUseCase get propuestasUseCase => PropuestasUseCase(
        create: CreatePropuestaUseCase(propuestarepository),
        getmostrar: GetMostrarUseCase(propuestarepository),
      );
}
