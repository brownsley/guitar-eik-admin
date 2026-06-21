import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:guitar_eik_admin/auth_wrapper.dart';
import 'package:guitar_eik_admin/bloc/artist/create/artist_create_cubit.dart';
import 'package:guitar_eik_admin/bloc/artist/search/artist_search_cubit.dart';
import 'package:guitar_eik_admin/bloc/song/create/song_create_cubit.dart';
import 'package:guitar_eik_admin/screen/artist_create.dart';
import 'package:guitar_eik_admin/screen/song_create.dart';
import 'package:guitar_eik_admin/service/api_service.dart';
import 'package:guitar_eik_admin/service/artitst_service.dart';
import 'package:guitar_eik_admin/service/song_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ArtistCreateCubit>(
          create: (context) => ArtistCreateCubit(
            artitstService: ArtitstService(apiService: ApiService()),
          ),
        ),
        BlocProvider<ArtistSearchCubit>(
          create: (context) => ArtistSearchCubit(
            artitstService: ArtitstService(apiService: ApiService()),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: AuthWrapper(),
        routes: {
          '/create-artist': (context) => BlocProvider(
            create: (context) => ArtistCreateCubit(
              artitstService: ArtitstService(apiService: ApiService()),
            ),
            child: ArtistCreate(),
          ),
          '/create-song': (context) => MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => SongCreateCubit(
                  songService: SongService(apiService: ApiService()),
                ),
              ),
              BlocProvider(
                create: (context) => ArtistSearchCubit(
                  artitstService: ArtitstService(apiService: ApiService()),
                ),
              ),
            ],
            child: SongCreate(),
          ),
        },
      ),
    );
  }
}
