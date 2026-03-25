import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/TrabajosUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/models/RecentJobs.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';

part 'asignaciones_event.dart';
part 'asignaciones_state.dart';

class AsignacionesBloc extends Bloc<AsignacionesEvent, AsignacionesState> {
  TrabajosUseCase trabajosUseCase;
  AsignacionesBloc(this.trabajosUseCase) : super(const AsignacionesState()) {
    on<TrabajosAsignadosInitEvent>((event, emit) async {
      Resource response = await trabajosUseCase.getJobsAsignados.run();

      if (response is Success) {
        final res = response.data as RecentJobs;

        emit(state.copyWith(listjobs: res.data));
      }
    });

    on<TrabajoFinalizado>((event, emit) async {
      Resource response = await trabajosUseCase.completadoJob.run(event.value);

      if (response is Success) {
        // final res = response.data as RecentJobs;

        // emit(state.copyWith(listjobs: res.data));
        add(TrabajosAsignadosInitEvent());
      }
    });
  }
}
