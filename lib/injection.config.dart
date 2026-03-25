// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:labolsitadetrabajo/src/data/dataSource/local/SharedPref.dart'
    as _i1010;
import 'package:labolsitadetrabajo/src/data/dataSource/remote/services/AuthService.dart'
    as _i1030;
import 'package:labolsitadetrabajo/src/data/dataSource/remote/services/PropuestasService.dart'
    as _i685;
import 'package:labolsitadetrabajo/src/data/dataSource/remote/services/TrabajoService.dart'
    as _i891;
import 'package:labolsitadetrabajo/src/data/dataSource/remote/services/UsersService.dart'
    as _i689;
import 'package:labolsitadetrabajo/src/di/AppModule.dart' as _i1008;
import 'package:labolsitadetrabajo/src/domain/repository/AuthRepository.dart'
    as _i295;
import 'package:labolsitadetrabajo/src/domain/repository/PropuestaRepository.dart'
    as _i833;
import 'package:labolsitadetrabajo/src/domain/repository/TrabajoRepository.dart'
    as _i91;
import 'package:labolsitadetrabajo/src/domain/repository/UsersRepository.dart'
    as _i995;
import 'package:labolsitadetrabajo/src/domain/UseCases/auth/AuthUseCases.dart'
    as _i175;
import 'package:labolsitadetrabajo/src/domain/UseCases/propuestas/PropuestasUseCase.dart'
    as _i767;
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/TrabajosUseCase.dart'
    as _i139;
import 'package:labolsitadetrabajo/src/domain/UseCases/users/UsersUseCase.dart'
    as _i963;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final appModule = _$AppModule();
    gh.factory<_i1010.SharedPref>(() => appModule.sharedpref);
    gh.factoryAsync<String>(() => appModule.token);
    gh.factory<_i1030.Authservice>(() => appModule.authservice);
    gh.factory<_i689.UsersService>(() => appModule.usersService);
    gh.factory<_i891.TrabajoService>(() => appModule.trabajoService);
    gh.factory<_i685.PropuestasService>(() => appModule.propuestasService);
    gh.factory<_i295.Authrepository>(() => appModule.authrepository);
    gh.factory<_i995.UsersRepository>(() => appModule.usersRepository);
    gh.factory<_i91.Trabajorepository>(() => appModule.trabajorepository);
    gh.factory<_i833.Propuestarepository>(() => appModule.propuestarepository);
    gh.factory<_i175.Authusecases>(() => appModule.authusecases);
    gh.factory<_i963.UsersUseCase>(() => appModule.usersUseCase);
    gh.factory<_i139.TrabajosUseCase>(() => appModule.trabajosUseCase);
    gh.factory<_i767.PropuestasUseCase>(() => appModule.propuestasUseCase);
    return this;
  }
}

class _$AppModule extends _i1008.AppModule {}
