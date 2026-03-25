import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/TrabajosUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/models/Habilidad.dart';
import 'package:labolsitadetrabajo/src/domain/models/RecentJobs.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';

part 'client_search_event.dart';
part 'client_search_state.dart';

class ClientSearchBloc extends Bloc<ClientSearchEvent, ClientSearchState> {
  TrabajosUseCase trabajosUseCase;
  ClientSearchBloc(this.trabajosUseCase) : super(const ClientSearchState()) {
    on<ClientSearchInitEvent>((event, emit) async {
      Resource response = await trabajosUseCase.gethabilities.run();

      if (response is Success) {
        final res = response.data as Habilidad;

        emit(state.copyWith(listahab: res.data));
        // print("Esta es la respuesta ${res.data as Datum}");
      }
      add(SearchAleatorioJobs());
    });

    on<SearchAleatorioJobs>((event, emit) async {
      Resource response = await trabajosUseCase.getaleatoriojob.run();

      if (response is Success) {
        final res = response.data as RecentJobs;

        emit(state.copyWith(listjobs: res.data));
        // print("Esta es la respuesta ${res.data as Datum}");
      }
    });

    on<SearchJobs>((event, emit) async {
      emit(state.copyWith(page: 0));

      Resource response = await trabajosUseCase.getsearchjobs
          .run(event.value, state.listhabsel!, state.experiencia!, state.page!);

      if (response is Success) {
        final res = response.data as RecentJobs;

        emit(state.copyWith(
          listjobs: res.data,
          search: event.value,
          mostrar: res.data.length < 10 ? false : true,
        ));
        // print("Esta es la respuesta ${res.data as Datum}");
      }
    });

    on<ShowMore>((event, emit) async {
      emit(state.copyWith(page: (state.page! + 1)));

      Resource response = await trabajosUseCase.getsearchjobs
          .run(event.value, state.listhabsel!, state.experiencia!, state.page!);

      if (response is Success) {
        final res = response.data as RecentJobs;
        // List<Trabajo> lista = state.listjobs!;

        emit(state.copyWith(
          listjobs: [...state.listjobs!, ...res.data],
          search: event.value,
          mostrar: res.data.length < 10 ? false : true,
        ));
        // print("Esta es la respuesta ${res.data as Datum}");
      }
    });

    on<ExperienciaChanged>((event, emit) async {
      final experiencia = event.value;
      emit(state.copyWith(
        experiencia: experiencia,
      ));
    });

    on<ChangeSearch>((event, emit) async {
      final experiencia = event.value;
      emit(state.copyWith(
        search: experiencia,
      ));
    });

    on<CleanSearch>((event, emit) async {
      emit(state.copyWith(
        search: '',
      ));
    });
  }
}
