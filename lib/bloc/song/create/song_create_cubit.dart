import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:guitar_eik_admin/service/song_service.dart';
import 'package:meta/meta.dart';

part 'song_create_state.dart';

class SongCreateCubit extends Cubit<SongCreateState> {
  final SongService _songService;
  SongCreateCubit({required this._songService}) : super(SongCreateInitial());

  Future<void> createSong(
    String title,
    String lyric,
    List<int> artists,
    File cover,
  ) async {
    emit(SongCreateLoading());
    try {
      await _songService.createSong(title, lyric, artists, cover);
      emit(SongCreateSuccess());
    } catch (e) {
      emit(SongCreateError(error: e.toString()));
    }
  }
}
