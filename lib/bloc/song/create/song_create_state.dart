part of 'song_create_cubit.dart';

@immutable
sealed class SongCreateState {}

final class SongCreateInitial extends SongCreateState {}

final class SongCreateLoading extends SongCreateState {}

final class SongCreateError extends SongCreateState {
  final String error;
  SongCreateError({required this.error});
}

final class SongCreateSuccess extends SongCreateState {}
