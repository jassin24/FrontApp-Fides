import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/TrabajosUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/users/UsersUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/models/Habilidad.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';
import 'package:labolsitadetrabajo/src/infrastructure/inputs/inputsjobs.dart';

part 'updateper_event.dart';
part 'updateper_state.dart';

class UpdateperBloc extends Bloc<UpdateperEvent, UpdateperState> {
  TrabajosUseCase trabajosUseCase;
  UsersUseCase usersUseCase;
  final formkey = GlobalKey<FormState>();
  UpdateperBloc(this.trabajosUseCase, this.usersUseCase) : super(const UpdateperState()) {
    on<UpdateperEventInit>((event, emit) async {
      // emit(state.copyWith(formkey: formkey));
      Resource response = await trabajosUseCase.gethabilities.run();

      emit(state.copyWith(responsehabilidad: response, formkey: formkey));

      final reshab = state.responsehabilidad;
      if (reshab is Success) {
        final res = reshab.data as Habilidad;

        emit(state.copyWith(listahab: res.data, formkey: formkey));

        // print("Esta es la respuesta ${res.data as Datum}");
      }
    });

    on<FormSubmit>((event, emit) async {
      emit(
        state.copyWith(
          response: Loading(),
          formkey: formkey,
          isValid: Formz.validate([
            state.descripcion,
          ]),
        ),
      );

      Resource response =
          await usersUseCase.updateworker.run(state.descripcion.value, state.listhabsel);
      emit(state.copyWith(response: response, formkey: formkey));
    });

    on<DescripcionChanged>((event, emit) async {
      final descripcion = Descripcion.dirty(event.value);
      emit(state.copyWith(
        descripcion: descripcion,
        formkey: formkey,
        isValid: Formz.validate([
          descripcion,
        ]),
      ));
    });

    on<Changeselect>((event, emit) async {
      emit(state.copyWith(
        listahab: event.value,
        listhabsel: state.listahab?.where((x) => x.sel == 1).toList(),
        formkey: formkey,
      ));
    });

    on<Chargedata>((event, emit) {
      final lista = state.listahab!.map((itemoriginal) {
        final actualizado = event.lista
            .firstWhere((itemnuevo) => itemnuevo.id == itemoriginal.id, orElse: () => itemoriginal);
        return actualizado;
      }).toList();
      if (event.value != '') {
        final descripcion = Descripcion.dirty(event.value);
        emit(state.copyWith(
          descripcion: descripcion,
          listahab: lista,
          listhabsel: lista.where((x) => x.sel == 1).toList(),
          formkey: formkey,
          isValid: Formz.validate([
            descripcion,
          ]),
        ));
      } else {
        emit(state.copyWith(
          listahab: lista,
          listhabsel: lista.where((x) => x.sel == 1).toList(),
          formkey: formkey,
        ));
      }
    });
  }

  void descripcionChanged(String value) {
    add(DescripcionChanged(value));
  }

  void changeselect(List<Datum> value) {
    add(Changeselect(value));
  }
}
