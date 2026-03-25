import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/auth/AuthUseCases.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/TrabajosUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/models/AuthResponse.dart';
import 'package:labolsitadetrabajo/src/domain/models/RecentJobs.dart';
import 'package:labolsitadetrabajo/src/domain/models/RespPublicidad.dart';
import 'package:labolsitadetrabajo/src/domain/models/ResponseStatus.dart';
import 'package:labolsitadetrabajo/src/domain/models/User.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';

part 'client_home_event.dart';
part 'client_home_state.dart';

class ClientHomeBloc extends Bloc<ClientHomeEvent, ClientHomeState> {
  Authusecases authusecases;
  TrabajosUseCase trabajosUseCase;
  ClientHomeBloc(this.trabajosUseCase, this.authusecases) : super(const ClientHomeState()) {
    on<Logout>((event, emit) async {
      await authusecases.logout.run();
    });

    on<ClientHomeInitEvent>((event, emit) async {
      add(ActualizaInfo());
      emit(state.copyWith(formStatus: FormStatus.posting));
      Resource response = await trabajosUseCase.getjobsrecent.run();
      Resource response2 = await trabajosUseCase.getproxvencer.run();
      Resource respubli = await trabajosUseCase.getpublicidad.run();
      emit(state.copyWith(response: response));
      final resven = response2;
      final reshab = state.response;
      final respublicidad = respubli;
      if (reshab is Success) {
        final res = reshab.data as RecentJobs;
        emit(state.copyWith(listjobrecent: res.data));
      }
      if (resven is Success) {
        final res = resven.data as RecentJobs;
        emit(state.copyWith(listjobvenc: res.data));
      }
      if (respublicidad is Success) {
        final res = respublicidad.data as RespPublicidad;
        emit(state.copyWith(listpublicidad: res.data));
      }
      emit(state.copyWith(formStatus: FormStatus.valid));
    });

    on<ActualizaInfo>((event, emit) async {
      AuthResponse authResponse = await authusecases.getusersession.run();
      emit(state.copyWith(user: authResponse.user));
    });

    on<Savejob>((event, emit) async {
      emit(state.copyWith(statussave: false));
      Resource response = await trabajosUseCase.getsavejob.run(event.value);
      final reshab = response;
      if (reshab is Success) {
        final res = reshab.data as ResponseStatus;
        if (res.status == "OK") {
          emit(state.copyWith(statussave: true));
        }
      }
    });
  }
}
