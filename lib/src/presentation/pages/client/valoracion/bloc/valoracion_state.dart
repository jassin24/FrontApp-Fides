part of 'valoracion_bloc.dart';

class ValoracionState extends Equatable {
  final Resource? response;
  const ValoracionState({
    this.response,
  });

  ValoracionState copyWith({
    Resource? response,
  }) =>
      ValoracionState(
        response: response ?? this.response,
      );

  @override
  List<Object?> get props => [response];
}
