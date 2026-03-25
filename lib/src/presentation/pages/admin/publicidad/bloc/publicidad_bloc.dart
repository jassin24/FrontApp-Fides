import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:formz/formz.dart';
import 'package:image_picker/image_picker.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/users/UsersUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/models/ResponseStatus.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';
import 'package:labolsitadetrabajo/src/infrastructure/inputs/inputsjobs.dart';
import 'package:labolsitadetrabajo/src/infrastructure/inputs/publicidad/links.dart';

part 'publicidad_event.dart';
part 'publicidad_state.dart';

class PublicidadBloc extends Bloc<PublicidadEvent, PublicidadState> {
  UsersUseCase usersUseCase;
  PublicidadBloc(this.usersUseCase) : super(const PublicidadState()) {
    on<PickImage>((event, emit) async {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        //Si el usuario selecciona una imagen
        emit(
          state.copyWith(image: File(image.path)),
        );
      }
    });

    on<ResetForm>((event, emit) async {
      emit(
        state.copyWith(
            image: null,
            titulo: const Link.pure(),
            link: const Link.pure(),
            fecha: const Fecha.pure()),
      );
    });

    on<TakePhoto>((event, emit) async {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: ImageSource.camera);
      if (image != null) {
        //Si el usuario saca una foto
        emit(
          state.copyWith(
            image: File(image.path),
          ),
        );
      }
    });

    on<FechaChanged>((event, emit) async {
      final fecha = Fecha.dirty(event.value);
      emit(state.copyWith(
        fecha: fecha,
        isValid: Formz.validate([fecha, state.titulo, state.link]),
      ));
    });

    on<LinkChanged>((event, emit) async {
      final link = Link.dirty(event.value);
      emit(state.copyWith(
        link: link,
        isValid: Formz.validate([
          link,
          state.fecha,
          state.titulo,
        ]),
      ));
    });

    on<TituloChanged>((event, emit) async {
      final titulo = Link.dirty(event.value);
      emit(state.copyWith(
        titulo: titulo,
        isValid: Formz.validate([
          titulo,
          state.fecha,
          state.link,
        ]),
      ));
    });

    on<FormSubmit>((event, emit) async {
      emit(
        state.copyWith(
          response: Loading(),
        ),
      );
      Resource response = await usersUseCase.postPublicidad
          .run(state.fecha.value, state.image!, state.titulo.value, state.link.value);
      emit(
        state.copyWith(
          response: response,
        ),
      );

      if (response is ErrorData) {
        Fluttertoast.showToast(msg: response.message, toastLength: Toast.LENGTH_SHORT);
      } else if (response is Success) {
        final res = response.data as ResponseStatus;
        Fluttertoast.showToast(msg: res.message, toastLength: Toast.LENGTH_SHORT);
        add(ResetForm());
      }
    });
  }

  void fechaChanged(String value) {
    add(FechaChanged(value));
  }

  void tituloChanged(String value) {
    add(TituloChanged(value));
  }

  void linkChanged(String value) {
    add(LinkChanged(value));
  }
}
