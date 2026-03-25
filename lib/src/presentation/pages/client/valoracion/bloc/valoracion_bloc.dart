import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/TrabajosUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/models/ResponseStatus.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';

part 'valoracion_event.dart';
part 'valoracion_state.dart';

class ValoracionBloc extends Bloc<ValoracionEvent, ValoracionState> {
  TrabajosUseCase trabajosUseCase;
  ValoracionBloc(this.trabajosUseCase) : super(const ValoracionState()) {
    on<FormSubmit>((event, emit) async {
      Resource response = await trabajosUseCase.valoracion
          .run(event.id, event.comunicacion, event.puntualidad, event.honestidad);

      if (response is Success) {
        final res = response.data as ResponseStatus;
        Fluttertoast.showToast(msg: res.message, toastLength: Toast.LENGTH_LONG);
        emit(state.copyWith(response: response));
      }
    });
  }
}
