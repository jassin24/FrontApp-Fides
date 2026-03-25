import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/TrabajosUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/models/RecentJobs.dart';
import 'package:labolsitadetrabajo/src/domain/models/ResponseStatus.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';

part 'trabajos_publicados_event.dart';
part 'trabajos_publicados_state.dart';

class TrabajosPublicadosBloc extends Bloc<TrabajosPublicadosEvent, TrabajosPublicadosState> {
  TrabajosUseCase trabajosUseCase;
  TrabajosPublicadosBloc(this.trabajosUseCase) : super(const TrabajosPublicadosState()) {
    on<TrabajosPublicadosInitEvent>((event, emit) async {
      emit(state.copyWith(formStatus: FormStatus.posting));
      Resource response = await trabajosUseCase.getJobsPublicados.run();

      if (response is Success) {
        final res = response.data as RecentJobs;

        emit(state.copyWith(listjobs: res.data));
      } else if (response is ErrorData) {
        Fluttertoast.showToast(msg: response.message, toastLength: Toast.LENGTH_SHORT);
      }
      emit(state.copyWith(formStatus: FormStatus.valid));
    });

    on<TrabajoDelete>((event, emit) async {
      Resource response = await trabajosUseCase.getdeletejob.run(event.value);

      if (response is Success) {
        final res = response.data as ResponseStatus;
        Fluttertoast.showToast(msg: res.message, toastLength: Toast.LENGTH_SHORT);
        add(TrabajosPublicadosInitEvent());
      } else if (response is ErrorData) {
        Fluttertoast.showToast(msg: response.message, toastLength: Toast.LENGTH_SHORT);
      }
    });

    on<TrabajoCancel>((event, emit) async {
      Resource response = await trabajosUseCase.getCancelJob.run(event.value);

      if (response is Success) {
        final res = response.data as ResponseStatus;
        Fluttertoast.showToast(msg: res.message, toastLength: Toast.LENGTH_SHORT);
        add(TrabajosPublicadosInitEvent());
      }
    });

    on<TrabajoCancelConfirm>((event, emit) async {
      Resource response = await trabajosUseCase.getConfirmCancelJob.run(event.value);

      if (response is Success) {
        final res = response.data as ResponseStatus;
        Fluttertoast.showToast(msg: res.message, toastLength: Toast.LENGTH_SHORT);
        add(TrabajosPublicadosInitEvent());
      }
    });
  }
}
