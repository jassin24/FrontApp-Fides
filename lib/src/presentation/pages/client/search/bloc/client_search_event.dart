part of 'client_search_bloc.dart';

sealed class ClientSearchEvent {
  const ClientSearchEvent();
}

class ClientSearchInitEvent extends ClientSearchEvent {}

class SearchAleatorioJobs extends ClientSearchEvent {}

class CleanSearch extends ClientSearchEvent {}

class SearchJobs extends ClientSearchEvent {
  final String value;
  const SearchJobs(this.value);
}

class ShowMore extends ClientSearchEvent {
  final String value;
  const ShowMore(this.value);
}

class ChangeSearch extends ClientSearchEvent {
  final String value;
  const ChangeSearch(this.value);
}

class ExperienciaChanged extends ClientSearchEvent {
  final String value;
  const ExperienciaChanged(this.value);
}
