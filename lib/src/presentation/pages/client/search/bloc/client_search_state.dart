part of 'client_search_bloc.dart';

class ClientSearchState extends Equatable {
  final Resource? response;
  final String? experiencia;
  final String? search;
  final bool? mostrar;
  final List<Datum>? listahab;
  final List<Datum>? listhabsel;
  final List<Trabajo>? listjobs;
  final int? page;
  const ClientSearchState(
      {this.response,
      this.search = '',
      this.page = 0,
      this.mostrar = true,
      this.experiencia = '2',
      this.listahab = const [],
      this.listhabsel = const [],
      this.listjobs = const []});

  ClientSearchState copyWith({
    Resource? response,
    int? page,
    String? experiencia,
    String? search,
    bool? mostrar,
    List<Datum>? listahab,
    List<Datum>? listhabsel,
    List<Trabajo>? listjobs,
  }) =>
      ClientSearchState(
        response: response ?? this.response,
        page: page ?? this.page,
        mostrar: mostrar ?? this.mostrar,
        search: search ?? this.search,
        experiencia: experiencia ?? this.experiencia,
        listahab: listahab ?? this.listahab,
        listhabsel: listhabsel ?? this.listhabsel,
        listjobs: listjobs ?? this.listjobs,
      );

  @override
  List<Object?> get props =>
      [response, page, mostrar, search, experiencia, listahab, listhabsel, listjobs];
}
