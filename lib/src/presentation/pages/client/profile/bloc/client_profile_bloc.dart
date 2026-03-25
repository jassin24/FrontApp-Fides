import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/auth/AuthUseCases.dart';
import 'package:labolsitadetrabajo/src/domain/models/AuthResponse.dart';
import 'package:labolsitadetrabajo/src/domain/models/User.dart';

part 'client_profile_event.dart';
part 'client_profile_state.dart';

class ClientProfileBloc extends Bloc<ClientProfileEvent, ClientProfileState> {
  Authusecases authusecases;
  ClientProfileBloc(this.authusecases) : super(const ClientProfileState()) {
    on<GetUserInfoProfile>((event, emit) async {
      AuthResponse authResponse = await authusecases.getusersession.run();
      emit(state.copyWith(user: authResponse.user));
    });
  }
}
