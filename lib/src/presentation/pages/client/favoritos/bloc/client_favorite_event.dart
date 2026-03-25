part of 'client_favorite_bloc.dart';

abstract class ClientFavoriteEvent {
  const ClientFavoriteEvent();
}

class ClientFavoriteInitEvent extends ClientFavoriteEvent {}

class LoadSavesJobs extends ClientFavoriteEvent {}
