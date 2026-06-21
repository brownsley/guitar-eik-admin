part of 'artist_create_cubit.dart';

@immutable
sealed class ArtistCreateState {}

final class ArtistCreateInitial extends ArtistCreateState {}

final class ArtistCreateLoading extends ArtistCreateState {}

// ignore: must_be_immutable
final class ArtistCreateError extends ArtistCreateState {
  String error;
  ArtistCreateError(this.error);
}

final class ArtistCreateSuccess extends ArtistCreateState {}
