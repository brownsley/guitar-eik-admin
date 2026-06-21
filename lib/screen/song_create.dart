import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:guitar_eik_admin/bloc/artist/search/artist_search_cubit.dart';
import 'package:guitar_eik_admin/bloc/song/create/song_create_cubit.dart';
import 'package:guitar_eik_admin/model/artist_model.dart';
import 'package:guitar_eik_admin/utils/image_picker.dart';
import 'package:guitar_eik_admin/utils/loading_view.dart';

class SongCreate extends StatefulWidget {
  const SongCreate({super.key});

  @override
  State<SongCreate> createState() => _SongCreateState();
}

class _SongCreateState extends State<SongCreate> {
  final _titleController = TextEditingController();
  final _lyricController = TextEditingController();
  final _searchController = TextEditingController();
  File? _selectedImage;
  final List<ArtistModel> _selectedArtists = [];

  void _toggleArtist(ArtistModel artist) {
    setState(() {
      if (_selectedArtists.any((a) => a.id == artist.id)) {
        _selectedArtists.removeWhere((a) => a.id == artist.id);
      } else {
        _selectedArtists.add(artist);
      }
    });
  }

  void _handleCreate() {
    if (_titleController.text.trim().isEmpty)
      return _showError("Enter song title");
    if (_lyricController.text.trim().isEmpty) return _showError("Enter lyrics");
    if (_selectedImage == null) return _showError("Select a cover image");
    if (_selectedArtists.isEmpty)
      return _showError("Select at least one artist");

    context.read<SongCreateCubit>().createSong(
      _titleController.text.trim(),
      _lyricController.text.trim(),
      _selectedArtists.map((a) => a.id).toList(),
      _selectedImage!,
    );
  }

  void _showError(String msg) => ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(msg), backgroundColor: Colors.redAccent),
  );

  @override
  Widget build(BuildContext context) {
    return BlocListener<SongCreateCubit, SongCreateState>(
      listener: (context, state) {
        if (state is SongCreateError) _showError(state.error);
        if (state is SongCreateSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Song Saved!"),
              backgroundColor: Colors.green,
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text("Create New Song")),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _buildInputSection(),
              const SizedBox(height: 20),
              _buildArtistSection(),
              const SizedBox(height: 30),
              _buildSubmitButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputSection() => Column(
    children: [
      TextField(
        controller: _titleController,
        decoration: const InputDecoration(
          labelText: "Title",
          border: OutlineInputBorder(),
        ),
      ),
      const SizedBox(height: 15),
      TextField(
        controller: _lyricController,
        maxLines: 5,
        decoration: const InputDecoration(
          labelText: "Lyrics",
          border: OutlineInputBorder(),
        ),
      ),
      const SizedBox(height: 15),
      Container(
        height: 150,
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(8),
        ),
        child: _selectedImage == null
            ? Center(
                child: ImagePickerWidget(
                  onImageSelected: (f) => setState(() => _selectedImage = f),
                ),
              )
            : Stack(
                fit: StackFit.expand,
                children: [
                  Image.file(_selectedImage!, fit: BoxFit.cover),
                  Positioned(
                    right: 5,
                    top: 5,
                    child: IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => setState(() => _selectedImage = null),
                    ),
                  ),
                ],
              ),
      ),
    ],
  );

  Widget _buildArtistSection() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        "Select Artists",
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      Wrap(
        spacing: 8,
        children: _selectedArtists
            .map(
              (a) =>
                  Chip(label: Text(a.name), onDeleted: () => _toggleArtist(a)),
            )
            .toList(),
      ),
      TextField(
        controller: _searchController,
        decoration: const InputDecoration(
          labelText: "Search Artist",
          prefixIcon: Icon(Icons.search),
        ),
        onChanged: (val) => context.read<ArtistSearchCubit>().artistSearch(val),
      ),
      SizedBox(
        height: 150,
        child: BlocBuilder<ArtistSearchCubit, ArtistSearchState>(
          builder: (context, state) {
            if (state is ArtistSearchLoading) return const LoadingView();
            if (state is ArtistSearchSuccess) {
              return ListView.builder(
                itemCount: state.artists.length,
                itemBuilder: (context, i) {
                  final artist = state.artists[i];
                  final isAdded = _selectedArtists.any(
                    (a) => a.id == artist.id,
                  );
                  return ListTile(
                    title: Text(artist.name),
                    trailing: Icon(
                      isAdded ? Icons.check_circle : Icons.add,
                      color: isAdded ? Colors.green : null,
                    ),
                    onTap: () => _toggleArtist(artist),
                  );
                },
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    ],
  );

  Widget _buildSubmitButton() => BlocBuilder<SongCreateCubit, SongCreateState>(
    builder: (context, state) {
      final isLoading = state is SongCreateLoading;
      return ElevatedButton(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 50),
        ),
        onPressed: isLoading ? null : _handleCreate,
        child: isLoading
            ? const CircularProgressIndicator(color: Colors.white)
            : const Text("SAVE SONG"),
      );
    },
  );
}
