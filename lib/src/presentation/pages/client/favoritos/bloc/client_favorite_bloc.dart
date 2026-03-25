import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:labolsitadetrabajo/src/domain/UseCases/trabajo/TrabajosUseCase.dart';
import 'package:labolsitadetrabajo/src/domain/models/RecentJobs.dart';
import 'package:labolsitadetrabajo/src/domain/utils/Resource.dart';

part 'client_favorite_event.dart';
part 'client_favorite_state.dart';

class ClientFavoriteBloc extends Bloc<ClientFavoriteEvent, ClientFavoriteState> {
  ClientFavoriteBloc(TrabajosUseCase trabajosUseCase) : super(const ClientFavoriteState()) {
    on<ClientFavoriteEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<ClientFavoriteInitEvent>((event, emit) async {
      add(LoadSavesJobs());
    });

    on<LoadSavesJobs>((event, emit) async {
      Resource response = await trabajosUseCase.getsavesjobs.run();
      if (response is Success) {
        final res = response.data as RecentJobs;
        emit(state.copyWith(listjobs: res.data));
      }
    });
  }
}
