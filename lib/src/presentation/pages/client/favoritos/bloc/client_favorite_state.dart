part of 'client_favorite_bloc.dart';

class ClientFavoriteState extends Equatable {
  final List<Trabajo>? listjobs;
  const ClientFavoriteState({
    this.listjobs = const [],
  });

  ClientFavoriteState copyWith({
    List<Trabajo>? listjobs,
  }) =>
      ClientFavoriteState(
        listjobs: listjobs ?? this.listjobs,
      );

  @override
  List<Object?> get props => [listjobs];
}
