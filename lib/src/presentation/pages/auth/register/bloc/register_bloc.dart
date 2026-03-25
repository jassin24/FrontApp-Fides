import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:formz/formz.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/auth/AuthUseCases.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';
import 'package:labolsitadetrabajo/src/infrastructure/inputs/inputs.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/register/bloc/register_event.dart';
import 'package:labolsitadetrabajo/src/presentation/pages/auth/register/bloc/register_state.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  Authusecases authusecases;
  RegisterBloc(this.authusecases) : super(const RegisterState()) {
    on<SaveUserSession>((event, emit) async {
      await authusecases.saveusersession.run(event.authResponse);
    });

    on<FormSubmit>((event, emit) async {
      emit(
        state.copyWith(response: Loading()),
      );

      Resource response = await authusecases.register.run(state.toUser());
      emit(state.copyWith(response: response));
      if (response is ErrorData) {
        Fluttertoast.showToast(msg: response.message, toastLength: Toast.LENGTH_SHORT);
      }
    });

    on<EmailChanged>((event, emit) {
      final email = Email.dirty(event.value);
      emit(
        state.copyWith(
          email: email,
          isValid: Formz.validate(
              [email, state.clave, state.nombres, state.apellidos, state.celular, state.ci]),
        ),
      );
    });

    on<NombresChanged>((event, emit) {
      final nombres = Nombres.dirty(event.value);
      emit(
        state.copyWith(
          nombres: nombres,
          isValid: Formz.validate(
              [nombres, state.email, state.clave, state.apellidos, state.celular, state.ci]),
        ),
      );
    });

    on<PasswordChanged>((event, emit) {
      final clave = Password.dirty(event.value);
      emit(
        state.copyWith(
          clave: clave,
          isValid: Formz.validate(
              [clave, state.email, state.nombres, state.apellidos, state.celular, state.ci]),
        ),
      );
    });

    on<ApellidosChanged>((event, emit) {
      final apellidos = Apellidos.dirty(event.value);
      emit(
        state.copyWith(
          apellidos: apellidos,
          isValid: Formz.validate(
              [apellidos, state.email, state.clave, state.nombres, state.celular, state.ci]),
        ),
      );
    });

    on<CelularChanged>((event, emit) {
      final celular = Celular.dirty(event.value);
      emit(
        state.copyWith(
          celular: celular,
          isValid: Formz.validate(
              [celular, state.email, state.clave, state.nombres, state.apellidos, state.ci]),
        ),
      );
    });

    on<CiChanged>((event, emit) {
      final ci = Ci.dirty(event.value);
      emit(
        state.copyWith(
          ci: ci,
          isValid: Formz.validate(
              [ci, state.email, state.clave, state.nombres, state.apellidos, state.celular]),
        ),
      );
    });
  }

  void emailChanged(String value) {
    add(EmailChanged(value: value));
  }

  void claveChanged(String value) {
    add(PasswordChanged(value: value));
  }

  void nombresChanged(String value) {
    add(NombresChanged(value: value));
  }

  void apellidosChanged(String value) {
    add(ApellidosChanged(value: value));
  }

  void celularChanged(String value) {
    add(CelularChanged(value: value));
  }

  void ciChanged(String value) {
    add(CiChanged(value: value));
  }
}
