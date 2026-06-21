import 'package:flutter/material.dart';
import 'package:flutter_chord/flutter_chord.dart';

class SongPreview extends StatelessWidget {
  final String lyric;

  const SongPreview({super.key, required this.lyric});

  @override
  Widget build(BuildContext context) {
    return LyricsRenderer(
      lyrics: lyric,
      textStyle: const TextStyle(fontSize: 16, color: Colors.black),
      chordStyle: const TextStyle(
        color: Colors.deepPurpleAccent,
        fontSize: 15,
        fontWeight: FontWeight.bold,
      ),

      onTapChord: () {},
      transposeIncrement: 0,
      scrollSpeed: 0,
    );
  }
}
