import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:guitar_eik_admin/bloc/artist/create/artist_create_cubit.dart';
import 'package:guitar_eik_admin/ui/text_input.dart';
import 'package:guitar_eik_admin/utils/image_picker.dart';

class ArtistCreate extends StatefulWidget {
  const ArtistCreate({super.key});

  @override
  State<ArtistCreate> createState() => _ArtistCreateState();
}

class _ArtistCreateState extends State<ArtistCreate> {
  final _nameController = TextEditingController();
  final _socialLinkController = TextEditingController();
  File? _profileImage;

  @override
  void dispose() {
    _nameController.dispose();
    _socialLinkController.dispose();
    super.dispose();
  }

  void _handleCreate() {
    if (_nameController.text.trim().isEmpty)
      return _showError("Enter artist name");
    if (_profileImage == null) return _showError("Select profile image");

    context.read<ArtistCreateCubit>().createArtist(
      _nameController.text.trim(),
      _profileImage!,
      _socialLinkController.text.trim(),
    );
  }

  void _showError(String msg) => ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(msg), backgroundColor: Colors.redAccent),
  );

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ArtistCreateCubit, ArtistCreateState>(
      listener: (context, state) {
        if (state is ArtistCreateSuccess) {
          _nameController.clear();
          _socialLinkController.clear();
          setState(() => _profileImage = null);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Artist Created Successfully!"),
              backgroundColor: Colors.green,
            ),
          );
        } else if (state is ArtistCreateError) {
          _showError(state.error);
        }
      },
      builder: (context, state) {
        final isLoading = state is ArtistCreateLoading;

        return Scaffold(
          appBar: AppBar(title: const Text("Create Artist")),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                _buildInputSection(),
                const SizedBox(height: 30),
                _buildSubmitButton(isLoading),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInputSection() => Column(
    children: [
      CustomTextField(controller: _nameController, label: "Artist Name"),
      const SizedBox(height: 15),
      CustomTextField(controller: _socialLinkController, label: "Social Link"),
      const SizedBox(height: 20),
      // Container matches the SongCreate image picker style
      Container(
        height: 150,
        width: 150,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(8),
        ),
        child: _profileImage == null
            ? Center(
                child: ImagePickerWidget(
                  onImageSelected: (f) => setState(() => _profileImage = f),
                ),
              )
            : Stack(
                fit: StackFit.expand,
                children: [
                  Image.file(_profileImage!, fit: BoxFit.cover),
                  Positioned(
                    right: 5,
                    top: 5,
                    child: IconButton(
                      icon: const Icon(
                        Icons.close,
                        color: Colors.white,
                        shadows: [Shadow(blurRadius: 5)],
                      ),
                      onPressed: () => setState(() => _profileImage = null),
                    ),
                  ),
                ],
              ),
      ),
    ],
  );

  Widget _buildSubmitButton(bool isLoading) => ElevatedButton(
    style: ElevatedButton.styleFrom(
      minimumSize: const Size(double.infinity, 50),
    ),
    onPressed: isLoading ? null : _handleCreate,
    child: isLoading
        ? const CircularProgressIndicator(color: Colors.white)
        : const Text("CREATE ARTIST"),
  );
}
