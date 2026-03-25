part of 'asignar_bloc.dart';

class AsignarState extends Equatable {
  final List<Propuesta>? listpropuestas;
  final Resource? response;
  final String? status;
  const AsignarState({this.listpropuestas = const [], this.response, this.status});

  AsignarState copyWith({
    Resource? response,
    List<Propuesta>? listpropuestas,
    String? status,
  }) =>
      AsignarState(
        response: response ?? this.response,
        listpropuestas: listpropuestas ?? this.listpropuestas,
        status: status ?? this.status,
      );
  @override
  List<Object?> get props => [listpropuestas, response, status];
}
