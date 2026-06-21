import 'package:bloc/bloc.dart';
import 'package:guitar_eik_admin/model/artist_model.dart';
import 'package:guitar_eik_admin/service/artitst_service.dart';
import 'package:meta/meta.dart';

part 'artist_search_state.dart';

class ArtistSearchCubit extends Cubit<ArtistSearchState> {
  final ArtitstService _artitstService;

  ArtistSearchCubit({required this._artitstService})
    : super(ArtistSearchInitial());

  Future<void> artistSearch(String query) async {
    if (query.trim().isEmpty) {
      emit(ArtistSearchInitial());
      return;
    }

    emit(ArtistSearchLoading());

    try {
      final artists = await _artitstService.artistSearch(query);
      if (artists.isEmpty) {
        emit(ArtistSearchError(message: "No artists found"));
      } else {
        emit(ArtistSearchSuccess(artists: artists));
      }
    } catch (e) {
      emit(ArtistSearchError(message: e.toString()));
    }
  }
}
