import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labolsitadetrabajo/injection.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/auth/AuthUseCases.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/propuestas/PropuestasUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/TrabajosUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/users/UsersUseCase.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/admin/publicidad/bloc/publicidad_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/login/bloc/LoginBloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/login/bloc/LoginEvent.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/register/bloc/register_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/reset/bloc/reset_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/add/bloc/clientadd_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/asignar/bloc/asignar_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/favoritos/bloc/client_favorite_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/home/bloc/client_home_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfil/info/bloc/perfil_info_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfil/update/bloc/perfil_update_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/asignaciones/bloc/asignaciones_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfiles/infoper/bloc/perfiles_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/perfiles/updateper/bloc/updateper_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/postular/bloc/postular_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/profile/bloc/client_profile_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/search/bloc/client_search_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/trabajos/bloc/trabajos_publicados_bloc.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/client/valoracion/bloc/valoracion_bloc.dart';

List<BlocProvider> blocProvider = [
  BlocProvider<LoginBloc>(
      create: (context) => LoginBloc(locator<Authusecases>())..add(LoginInitEvent())),
  BlocProvider<RegisterBloc>(create: (context) => RegisterBloc(locator<Authusecases>())),
  BlocProvider<ClientHomeBloc>(
      create: (context) => ClientHomeBloc(locator<TrabajosUseCase>(), locator<Authusecases>())
        ..add(ClientHomeInitEvent())),
  BlocProvider<ClientProfileBloc>(
      create: (context) => ClientProfileBloc(locator<Authusecases>())..add(GetUserInfoProfile())),
  BlocProvider<ClientaddBloc>(
      create: (context) => ClientaddBloc(locator<TrabajosUseCase>())..add(ClientAddInitEvent())),
  BlocProvider<ClientSearchBloc>(
      create: (context) =>
          ClientSearchBloc(locator<TrabajosUseCase>())..add(ClientSearchInitEvent())),
  BlocProvider<ClientFavoriteBloc>(
      create: (context) =>
          ClientFavoriteBloc(locator<TrabajosUseCase>())..add(ClientFavoriteInitEvent())),
  BlocProvider<PostularBloc>(
      create: (context) => PostularBloc(locator<PropuestasUseCase>())..add(PostularInitEvent())),
  BlocProvider<TrabajosPublicadosBloc>(
      create: (context) =>
          TrabajosPublicadosBloc(locator<TrabajosUseCase>())..add(TrabajosPublicadosInitEvent())),
  BlocProvider<AsignarBloc>(
      create: (context) => AsignarBloc(locator<PropuestasUseCase>(), locator<TrabajosUseCase>())),
  BlocProvider<PerfilInfoBloc>(
      create: (context) => PerfilInfoBloc(locator<Authusecases>())..add(GetUserInfo())),
  BlocProvider<PerfilUpdateBloc>(
      create: (context) => PerfilUpdateBloc(locator<UsersUseCase>(), locator<Authusecases>())),
  BlocProvider<AsignacionesBloc>(create: (context) => AsignacionesBloc(locator<TrabajosUseCase>())),
  BlocProvider<ValoracionBloc>(create: (context) => ValoracionBloc(locator<TrabajosUseCase>())),
  BlocProvider<UpdateperBloc>(
      create: (context) => UpdateperBloc(locator<TrabajosUseCase>(), locator<UsersUseCase>())
        ..add(UpdateperEventInit())),
  BlocProvider<PerfilesBloc>(
      create: (context) =>
          PerfilesBloc(locator<Authusecases>(), locator<UsersUseCase>())..add(GetUserInfoPerfil())),
  BlocProvider<ResetBloc>(create: (context) => ResetBloc(locator<UsersUseCase>())),
  BlocProvider<PublicidadBloc>(create: (context) => PublicidadBloc(locator<UsersUseCase>())),
];
