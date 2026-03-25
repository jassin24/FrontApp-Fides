import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/auth/AuthUseCases.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/users/UsersUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/models/AuthResponse.dart';
import 'package:labolsitadetrabajo/src/domain/models/Empleador.dart';
import 'package:labolsitadetrabajo/src/domain/models/RespOtherPerfil.dart';
import 'package:labolsitadetrabajo/src/domain/models/RespPerfil.dart';
import 'package:labolsitadetrabajo/src/domain/models/Trabajador.dart';
import 'package:labolsitadetrabajo/src/domain/models/User.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';

part 'perfiles_event.dart';
part 'perfiles_state.dart';

class PerfilesBloc extends Bloc<PerfilesEvent, PerfilesState> {
  Authusecases authusecases;
  UsersUseCase usersUseCase;
  PerfilesBloc(this.authusecases, this.usersUseCase) : super(const PerfilesState()) {
    on<GetUserInfoPerfil>((event, emit) async {
      AuthResponse authResponse = await authusecases.getusersession.run();
      emit(state.copyWith(user: authResponse.user, indice: 0));
      add(GetPerfilJob());
    });

    on<GetOtherPerfil>((event, emit) async {
      print(event.value);
      Resource respubli = await usersUseCase.getOtherPerfil.run(event.value);
      final respublicidad = respubli;
      if (respublicidad is Success) {
        final res = respublicidad.data as RespOtherPerfil;
        emit(state.copyWith(
            trabajador: res.trabajador, empleador: res.empleador, otheruser: res.user));
      }
    });

    on<GetPerfilJob>((event, emit) async {
      emit(state.copyWith(formStatus: FormStatus.posting));
      Resource respubli = await usersUseCase.getPerfil.run();
      final respublicidad = respubli;
      if (respublicidad is Success) {
        final res = respublicidad.data as RespPerfil;
        emit(state.copyWith(trabajador: res.trabajador, empleador: res.empleador));
      }
      emit(state.copyWith(formStatus: FormStatus.valid));
    });

    on<ChangeIndice>((event, emit) async {
      emit(state.copyWith(indice: event.value));
    });
  }

  void indiceChanged(int value) {
    add(ChangeIndice(value: value));
  }
}
