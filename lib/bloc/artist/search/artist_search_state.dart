part of 'artist_search_cubit.dart';

@immutable
sealed class ArtistSearchState {}

final class ArtistSearchInitial extends ArtistSearchState {}

final class ArtistSearchLoading extends ArtistSearchState {}

// ignore: must_be_immutable
final class ArtistSearchSuccess extends ArtistSearchState {
  List<ArtistModel> artists;
  ArtistSearchSuccess({required this.artists});
}

// ignore: must_be_immutable
final class ArtistSearchError extends ArtistSearchState {
  String message;
  ArtistSearchError({required this.message});
}
