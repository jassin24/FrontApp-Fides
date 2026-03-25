import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:formz/formz.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/TrabajosUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/models/Habilidad.dart';
import 'package:labolsitadetrabajo/src/domain/models/RecentJobs.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';
import 'package:labolsitadetrabajo/src/infrastructure/inputs/inputsjobs.dart';

part 'clientadd_event.dart';
part 'clientadd_state.dart';

class ClientaddBloc extends Bloc<ClientAddEvent, ClientAddState> {
  TrabajosUseCase trabajosUseCase;
  final formkey = GlobalKey<FormState>();
  ClientaddBloc(this.trabajosUseCase) : super(const ClientAddState()) {
    on<ClientAddInitEvent>((event, emit) async {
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
            state.encabezado,
            state.descripcion,
            state.contactar,
            state.experiencia,
            state.fecha,
            state.pago
          ]),
        ),
      );

      Resource response = await trabajosUseCase.create.run(state.toTrabajo(), state.listhabsel);
      emit(state.copyWith(response: response, formkey: formkey));

      if (response is ErrorData) {
        Fluttertoast.showToast(msg: response.message, toastLength: Toast.LENGTH_SHORT);
      }
    });

    on<EncabezadoChanged>((event, emit) async {
      final encabezado = Encabezado.dirty(event.value);
      emit(state.copyWith(
        encabezado: encabezado,
        isValid: Formz.validate([
          encabezado,
          state.descripcion,
          state.contactar,
          state.experiencia,
          state.fecha,
          state.pago
        ]),
        formkey: formkey,
      ));
    });

    on<DescripcionChanged>((event, emit) async {
      final descripcion = Descripcion.dirty(event.value);
      emit(state.copyWith(
        descripcion: descripcion,
        formkey: formkey,
        isValid: Formz.validate([
          descripcion,
          state.encabezado,
          state.contactar,
          state.experiencia,
          state.fecha,
          state.pago
        ]),
      ));
    });

    on<FechaChanged>((event, emit) async {
      final fecha = Fecha.dirty(event.value);
      emit(state.copyWith(
        fecha: fecha,
        formkey: formkey,
        isValid: Formz.validate([
          fecha,
          state.encabezado,
          state.descripcion,
          state.contactar,
          state.experiencia,
          state.pago
        ]),
      ));
    });

    on<ContactarChanged>((event, emit) async {
      final contactar = Contactar.dirty(event.value);
      emit(state.copyWith(
        contactar: contactar,
        formkey: formkey,
        isValid: Formz.validate([
          contactar,
          state.encabezado,
          state.descripcion,
          state.experiencia,
          state.fecha,
          state.pago
        ]),
      ));
    });

    on<ExperienciaChanged>((event, emit) async {
      final experiencia = Experiencia.dirty(event.value);
      emit(state.copyWith(
        experiencia: experiencia,
        formkey: formkey,
        isValid: Formz.validate([
          experiencia,
          state.encabezado,
          state.descripcion,
          state.contactar,
          state.fecha,
          state.pago
        ]),
      ));
    });

    on<PagoChanged>((event, emit) async {
      final pago = Pago.dirty(event.value);
      emit(state.copyWith(
        pago: pago,
        formkey: formkey,
        isValid: Formz.validate([
          pago,
          state.encabezado,
          state.descripcion,
          state.contactar,
          state.experiencia,
          state.fecha
        ]),
      ));
    });

    on<Changeselect>((event, emit) async {
      emit(state.copyWith(
        listahab: event.value,
        listhabsel: state.listahab?.where((x) => x.sel == 1).toList(),
        formkey: formkey,
      ));
      // habsel = state.listahab!.where((x) => x.sel == 1).toList();
      // print(state.listahab![0].toJson());
    });
  }

  void encabezadoChanged(String value) {
    add(EncabezadoChanged(value));
  }

  void descripcionChanged(String value) {
    add(DescripcionChanged(value));
  }

  void fechaChanged(String value) {
    add(FechaChanged(value));
  }

  void contactarChanged(String value) {
    add(ContactarChanged(value));
  }

  void experienciaChanged(String value) {
    add(ExperienciaChanged(value));
  }

  void pagoChanged(String value) {
    add(PagoChanged(value));
  }

  void changeselect(List<Datum> value) {
    add(Changeselect(value));
  }
}
