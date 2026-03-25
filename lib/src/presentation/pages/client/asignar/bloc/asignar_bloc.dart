import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/propuestas/PropuestasUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/TrabajosUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/models/Propuesta.dart';
import 'package:labolsitadetrabajo/src/domain/models/RespPropuestas.dart';
import 'package:labolsitadetrabajo/src/domain/models/ResponseStatus.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';

part 'asignar_event.dart';
part 'asignar_state.dart';

class AsignarBloc extends Bloc<AsignarEvent, AsignarState> {
  PropuestasUseCase propuestasUseCase;
  TrabajosUseCase trabajosUseCase;
  AsignarBloc(this.propuestasUseCase, this.trabajosUseCase) : super(const AsignarState()) {
    on<AsignarInitEvent>((event, emit) async {
      Resource response = await propuestasUseCase.getmostrar.run(event.value);
      if (response is Success) {
        final res = response.data as RespPropuestas;
        emit(
          state.copyWith(
            listpropuestas: res.data,
          ),
        );
      }
    });

    on<AsignarTrabajo>((event, emit) async {
      Resource response =
          await trabajosUseCase.trabajoasignar.run(event.idtrabajo, event.idusuario);
      if (response is Success) {
        final res = response.data as ResponseStatus;
        emit(
          state.copyWith(
            status: res.status,
          ),
        );
      }
    });
  }
}
