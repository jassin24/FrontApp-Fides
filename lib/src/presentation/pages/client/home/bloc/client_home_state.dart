part of 'client_home_bloc.dart';

enum FormStatus { invalid, valid, validating, posting }

class ClientHomeState extends Equatable {
  final User? user;
  final List<Trabajo>? listjobrecent;
  final List<Trabajo>? listjobvenc;
  final FormStatus formStatus;
  final List<Publicidad>? listpublicidad;
  final Resource? response;
  final bool? statussave;
  const ClientHomeState(
      {this.listjobrecent = const [],
      this.listjobvenc = const [],
      this.response,
      this.formStatus = FormStatus.invalid,
      this.listpublicidad = const [],
      this.statussave = false,
      this.user});

  ClientHomeState copyWith({
    FormStatus? formStatus,
    List<Trabajo>? listjobrecent,
    List<Trabajo>? listjobvenc,
    List<Publicidad>? listpublicidad,
    Resource? response,
    bool? statussave,
    User? user,
  }) =>
      ClientHomeState(
        formStatus: formStatus ?? this.formStatus,
        listjobrecent: listjobrecent ?? this.listjobrecent,
        listjobvenc: listjobvenc ?? this.listjobvenc,
        listpublicidad: listpublicidad ?? this.listpublicidad,
        response: response ?? this.response,
        statussave: statussave ?? this.statussave,
        user: user ?? this.user,
      );

  @override
  List<Object?> get props =>
      [listjobrecent, listjobvenc, listpublicidad, response, formStatus, statussave, user];
}
