import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';
import 'package:image_picker/image_picker.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/auth/AuthUseCases.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/users/UsersUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/models/AuthResponse.dart';
import 'package:labolsitadetrabajo/src/domain/models/User.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';
import 'package:labolsitadetrabajo/src/infrastructure/inputs/inputs.dart';

part 'perfil_update_event.dart';
part 'perfil_update_state.dart';

class PerfilUpdateBloc extends Bloc<PerfilUpdateEvent, PerfilUpdateState> {
  Authusecases authusecases;
  UsersUseCase usersUseCase;
  final formkey = GlobalKey<FormState>();
  PerfilUpdateBloc(this.usersUseCase, this.authusecases) : super(const PerfilUpdateState()) {
    on<PerfilUpdateInitEvent>((event, emit) {
      emit(
        state.copyWith(
          id: event.user?.id,
          nombres: Nombres.dirty(event.user?.nombres ?? ""),
          apellidos: Apellidos.dirty(event.user?.apellidos ?? ""),
          celular: Celular.dirty(event.user?.celular ?? ""),
          ci: Ci.dirty(event.user?.ci ?? ""),
          email: Email.dirty(event.user?.email ?? ""),
          formKey: formkey,
        ),
      );
    });

    on<UpdateUserSession>((event, emit) async {
      AuthResponse authResponse = await authusecases.getusersession.run();
      authResponse.user.nombres = event.user.nombres;
      authResponse.user.apellidos = event.user.apellidos;
      authResponse.user.celular = event.user.celular;
      authResponse.user.email = event.user.email;
      authResponse.user.ci = event.user.ci;
      authResponse.user.imagen = event.user.imagen;
      await authusecases.saveusersession.run(authResponse);
    });

    on<NombresChanged>((event, emit) async {
      print("nombre");
      final nombres = Nombres.dirty(event.value);
      emit(state.copyWith(
        nombres: nombres,
        isValid: Formz.validate([
          nombres,
          state.apellidos,
          state.celular,
          state.ci,
          state.email,
        ]),
        formKey: formkey,
      ));
    });

    on<ApellidosChanged>((event, emit) async {
      final apellidos = Apellidos.dirty(event.value);
      emit(state.copyWith(
        apellidos: apellidos,
        isValid: Formz.validate([
          apellidos,
          state.nombres,
          state.celular,
          state.ci,
          state.email,
        ]),
        formKey: formkey,
      ));
    });

    on<CiChanged>((event, emit) async {
      final ci = Ci.dirty(event.value);
      emit(state.copyWith(
        ci: ci,
        isValid: Formz.validate([
          ci,
          state.nombres,
          state.celular,
          state.apellidos,
          state.email,
        ]),
        formKey: formkey,
      ));
    });

    on<CelularChanged>((event, emit) async {
      final celular = Celular.dirty(event.value);
      emit(state.copyWith(
        celular: celular,
        isValid: Formz.validate([
          celular,
          state.nombres,
          state.ci,
          state.apellidos,
          state.email,
        ]),
        formKey: formkey,
      ));
    });

    on<EmailChanged>((event, emit) async {
      final email = Email.dirty(event.value);
      emit(state.copyWith(
        email: email,
        isValid: Formz.validate([
          email,
          state.nombres,
          state.ci,
          state.apellidos,
          state.celular,
        ]),
        formKey: formkey,
      ));
    });

    on<PickImage>((event, emit) async {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        //Si el usuario selecciona una imagen
        emit(
          state.copyWith(
            image: File(image.path),
            formKey: formkey,
          ),
        );
      }
    });

    on<TakePhoto>((event, emit) async {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: ImageSource.camera);
      if (image != null) {
        //Si el usuario saca una foto
        emit(
          state.copyWith(
            image: File(image.path),
            formKey: formkey,
          ),
        );
      }
    });

    on<FormSubmit>((event, emit) async {
      emit(
        state.copyWith(
          response: Loading(),
          formKey: formkey,
        ),
      );
      Resource response = await usersUseCase.update.run(state.id, state.toUser(), state.image);
      emit(
        state.copyWith(
          response: response,
          formKey: formkey,
        ),
      );
    });
  }

  void nombreChanged(String value) {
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

  void emailChanged(String value) {
    add(EmailChanged(value: value));
  }
}
