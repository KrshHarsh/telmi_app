import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class AudioPlayerClass {
  final player = AudioPlayer();
  Future<void> playAudio(BuildContext context, String assetPath) async {
    // Show loading dialog
    log("Assets path is $assetPath");
    try {
      log("Audio path is $assetPath");
      if (assetPath.startsWith("http")) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => const Center(child: CircularProgressIndicator()),
        );
        await player.setUrl(assetPath);
      } else if (assetPath.startsWith("/Users/zohaib")) {
        await player.setFilePath(assetPath);
      } else {
        await player.setAsset(assetPath);
      }

      // Now play the audio
      await player.play();
    } catch (t) {
      print('Error playing audio: $t');
    } finally {
      if (assetPath.startsWith("http")) {
        Navigator.of(context).pop();
      }
    }
  }

  void dispose() {
    player.dispose();
    player.dispose();
  }
}
