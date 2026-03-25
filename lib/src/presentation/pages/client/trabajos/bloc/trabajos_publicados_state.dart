part of 'trabajos_publicados_bloc.dart';

enum FormStatus { invalid, valid, validating, posting }

class TrabajosPublicadosState extends Equatable {
  final Resource? response;
  final FormStatus formStatus;
  final List<Trabajo>? listjobs;
  const TrabajosPublicadosState({
    this.response,
    this.listjobs = const [],
    this.formStatus = FormStatus.invalid,
  });

  TrabajosPublicadosState copyWith({
    Resource? response,
    final List<Trabajo>? listjobs,
    FormStatus? formStatus,
  }) =>
      TrabajosPublicadosState(
        response: response ?? this.response,
        listjobs: listjobs ?? this.listjobs,
        formStatus: formStatus ?? this.formStatus,
      );

  @override
  List<Object?> get props => [response, listjobs, formStatus];
}
