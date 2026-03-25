part of 'asignaciones_bloc.dart';

class AsignacionesState extends Equatable {
  final Resource? response;
  final List<Trabajo>? listjobs;
  const AsignacionesState({
    this.response,
    this.listjobs = const [],
  });

  AsignacionesState copyWith({
    Resource? response,
    final List<Trabajo>? listjobs,
  }) =>
      AsignacionesState(
        response: response ?? this.response,
        listjobs: listjobs ?? this.listjobs,
      );

  @override
  List<Object?> get props => [response, listjobs];
}
