import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/users/UsersUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/models/ResponseStatus.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';
import 'package:labolsitadetrabajo/src/infrastructure/inputs/inputs.dart';

part 'reset_event.dart';
part 'reset_state.dart';

class ResetBloc extends Bloc<ResetEvent, ResetState> {
  UsersUseCase usersUseCase;
  ResetBloc(this.usersUseCase) : super(const ResetState()) {
    on<EmailChanged>((event, emit) {
      final email = Email.dirty(event.value);
      emit(state.copyWith(
        email: email,
      ));
    });

    on<PassChanged>((event, emit) {
      final pass = Password.dirty(event.value);
      emit(state.copyWith(
        password: pass,
      ));
    });

    on<FormSubmit>((event, emit) async {
      emit(state.copyWith(response: Loading(), formStatus: FormStatus.posting));
      Resource response = await usersUseCase.sendEmailResetUseCase.run(state.email!.value);
      if (response is Success) {
        final res = response.data as ResponseStatus;
        if (res.status == "error") {
          Fluttertoast.showToast(msg: res.message, toastLength: Toast.LENGTH_SHORT);
          emit(state.copyWith(
            formStatus: FormStatus.invalid,
            response: response,
          ));
        } else {
          emit(state.copyWith(
            formStatus: FormStatus.valido,
            response: response,
          ));
        }
      }
    });

    on<FormOTPSubmit>((event, emit) async {
      emit(state.copyWith(response: Loading(), formStatus: FormStatus.posting));
      Resource response = await usersUseCase.validTok.run(state.email!.value, event.value);
      if (response is Success) {
        final res = response.data as ResponseStatus;
        if (res.status == "error") {
          Fluttertoast.showToast(msg: res.message, toastLength: Toast.LENGTH_SHORT);
          emit(state.copyWith(
            formStatus: FormStatus.invalid,
            response: response,
          ));
        } else {
          emit(state.copyWith(
            formStatus: FormStatus.valido,
            response: response,
            tok: res.message,
          ));
          emit(state.copyWith(
            formStatus: FormStatus.invalid,
            response: null,
          ));
        }
      }
    });

    on<ChangeSubmit>((event, emit) async {
      emit(state.copyWith(response: Loading(), formStatus: FormStatus.posting));
      Resource response = await usersUseCase.postChangePass
          .run(state.email!.value, state.tok!, state.password!.value);
      print(response);
      if (response is Success) {
        final res = response.data as ResponseStatus;
        if (res.status == "error") {
          Fluttertoast.showToast(msg: res.message, toastLength: Toast.LENGTH_SHORT);
          emit(state.copyWith(
            formStatus: FormStatus.invalid,
            response: response,
          ));
        } else {
          Fluttertoast.showToast(msg: res.message, toastLength: Toast.LENGTH_SHORT);
          emit(state.copyWith(
            formStatus: FormStatus.valido,
            response: response,
            tok: res.message,
          ));
        }
      }
    });
  }

  void emailChanged(String value) {
    add(EmailChanged(value));
  }

  void passChanged(String value) {
    add(PassChanged(value));
  }
}
