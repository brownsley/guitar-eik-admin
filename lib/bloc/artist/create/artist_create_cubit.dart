import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:guitar_eik_admin/service/artitst_service.dart';
import 'package:meta/meta.dart';

part 'artist_create_state.dart';

class ArtistCreateCubit extends Cubit<ArtistCreateState> {
  final ArtitstService _artitstService;
  ArtistCreateCubit({required this._artitstService})
    : super(ArtistCreateInitial());

  Future<void> createArtist(String name, File avater, String socialLink) async {
    emit(ArtistCreateLoading());
    try {
      await _artitstService.create(name, avater, socialLink);
      emit(ArtistCreateSuccess());
    } catch (e) {
      emit(ArtistCreateError(e.toString()));
    }
  }
}
