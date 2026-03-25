import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:formz/formz.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/propuestas/PropuestasUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/models/ResponseStatus.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';
import 'package:labolsitadetrabajo/src/infrastructure/inputs/inputsjobs.dart';

part 'postular_event.dart';
part 'postular_state.dart';

class PostularBloc extends Bloc<PostularEvent, PostularState> {
  PropuestasUseCase propuestasUseCase;
  final formkey = GlobalKey<FormState>();
  PostularBloc(this.propuestasUseCase) : super(const PostularState()) {
    on<PostularInitEvent>((event, emit) {
      emit(state.copyWith(formkey: formkey, formStatus: FormStatus.invalido));
    });

    on<DescripcionChanged>((event, emit) async {
      final descripcion = Descripcion.dirty(event.value);
      emit(state.copyWith(
        descripcion: descripcion,
        formkey: formkey,
        isValid: Formz.validate([
          descripcion,
          state.pago,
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
          state.descripcion,
        ]),
      ));
    });

    on<FormReset>((event, emit) {
      emit(
        state.copyWith(
          descripcion: const Descripcion.pure(),
          pago: const Pago.pure(),
          response: null,
          formkey: formkey,
        ),
      );
    });

    on<FormSubmit>((event, emit) async {
      emit(
        state.copyWith(
          response: Loading(),
          formStatus: FormStatus.enviado,
          formkey: formkey,
          isValid: Formz.validate([state.descripcion, state.pago]),
          descripcion: Descripcion.dirty(state.descripcion.value),
          pago: Pago.dirty(state.pago.value),
        ),
      );

      Resource response = await propuestasUseCase.create
          .run(state.descripcion.value, state.pago.value, int.parse(event.value));

      emit(state.copyWith(
        response: response,
        formkey: formkey,
        descripcion: Descripcion.dirty(state.descripcion.value),
        pago: Pago.dirty(state.pago.value),
      ));
      if (response is ErrorData) {
        Fluttertoast.showToast(msg: response.message, toastLength: Toast.LENGTH_SHORT);
      } else if (response is Success) {
        final res = response.data as ResponseStatus;
        Fluttertoast.showToast(msg: res.message, toastLength: Toast.LENGTH_SHORT);
        add(FormReset());
        emit(state.copyWith(
          formStatus: FormStatus.valido,
          formkey: formkey,
        ));
      }
    });
  }

  void descripcionChanged(String value) {
    add(DescripcionChanged(value));
  }

  void pagoChanged(String value) {
    add(PagoChanged(value));
  }
}
