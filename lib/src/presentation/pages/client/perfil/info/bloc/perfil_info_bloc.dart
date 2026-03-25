import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/auth/AuthUseCases.dart';
import 'package:labolsitadetrabajo/src/domain/models/AuthResponse.dart';
import 'package:labolsitadetrabajo/src/domain/models/User.dart';

part 'perfil_info_event.dart';
part 'perfil_info_state.dart';

class PerfilInfoBloc extends Bloc<PerfilInfoEvent, PerfilInfoState> {
  Authusecases authusecases;
  PerfilInfoBloc(this.authusecases) : super(const PerfilInfoState()) {
    on<GetUserInfo>((event, emit) async {
      AuthResponse authResponse = await authusecases.getusersession.run();
      emit(state.copyWith(user: authResponse.user));
    });
  }
}
