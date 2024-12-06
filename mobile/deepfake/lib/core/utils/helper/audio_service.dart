import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:just_audio/just_audio.dart';

class AudioService {
  AudioPlayer player = AudioPlayer();
  void setPlayer(player) {
    this.player = player;
  }

  String formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  void handlePlayPause() {
    if (player.playing) {
      player.pause();
    } else {
      player.play();
    }
  }

  void setAssets(String url) {
    player.setAsset(url);
  }

  void handleSeek(double position) {
    player.seek(Duration(seconds: position.toInt()));
  }

  void dispose() {
    player.dispose();
  }
}
