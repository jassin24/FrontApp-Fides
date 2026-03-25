import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:formz/formz.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/auth/AuthUseCases.dart';
import 'package:labolsitadetrabajo/src/domain/models/AuthResponse.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';
import 'package:labolsitadetrabajo/src/infrastructure/inputs/inputs.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/login/bloc/LoginEvent.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/login/bloc/LoginState.dart';

class LoginBloc extends Bloc<LoginEvent, Loginstate> {
  Authusecases authusecases;
  final formkey = GlobalKey<FormState>();

  LoginBloc(this.authusecases) : super(const Loginstate()) {
    on<LoginInitEvent>((event, emit) async {
      final first = await authusecases.getFirst.run();
      if (first == null) {
        emit(state.copyWith(isfirst: false));
        await authusecases.saveFirst.run();
      }
      AuthResponse? authresponse = await authusecases.getusersession.run();
      // print("Auth response session: ${authresponse?.toJson()}");
      // emit(state.copyWith(formkey: formkey));
      if (authresponse != null) {
        emit(state.copyWith(response: Success(authresponse)));
      }
    });

    on<SaveUserSession>((event, emit) async {
      await authusecases.saveusersession.run(event.authResponse);
    });

    on<FormSubmit>((event, emit) async {
      emit(state.copyWith(response: Loading()));
      Resource response = await authusecases.login.run(state.email.value, state.clave.value);
      emit(
        state.copyWith(
          response: response,
          formStatus: FormStatus.validating,
          email: Email.dirty(state.email.value),
          clave: Password.dirty(state.clave.value),
          isValid: Formz.validate([state.email, state.clave]),
        ),
      );
      if (response is ErrorData) {
        print(response.message);
        Fluttertoast.showToast(msg: response.message, toastLength: Toast.LENGTH_SHORT);
      }
    });

    on<EmailChanged>((event, emit) async {
      final email = Email.dirty(event.value);
      emit(state.copyWith(
        email: email,
        isValid: Formz.validate([
          email,
          state.clave,
        ]),
      ));
    });

    on<PasswordChanged>((event, emit) async {
      final password = Password.dirty(event.value);
      emit(state.copyWith(
        clave: password,
        isValid: Formz.validate([
          password,
          state.email,
        ]),
      ));
    });
  }

  void emailChanged(String value) {
    add(EmailChanged(value: value));
  }

  void passwordChanged(String value) {
    add(PasswordChanged(value: value));
  }
}
