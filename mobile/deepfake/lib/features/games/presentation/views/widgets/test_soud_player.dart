import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class Testing extends StatefulWidget {
  const Testing({super.key});

  @override
  State<Testing> createState() => _TestingState();
}

class _TestingState extends State<Testing> {
  final player =  getIt.get<AudioPlayer>();

  String formatDuration(Duration d) {
    final minutes= d.inMinutes.remainder(60);
    final seconds= d.inSeconds.remainder(60);
    return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }

  void handlePlayPause() {
    if (player.playing) {
      player.pause();
    } else {
      player.play();
    }
  }

  void handleSeek (double value) {
    player.seek(Duration(seconds: value.toInt()));
  }
  Duration position = Duration.zero;
  Duration? duration = Duration.zero;

@override
 void initState(){
    super.initState();
    //player.setUrl('play it from internet');
   // player.setAsset('assets/voices/test.mp3');
    player.setUrl('https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3');

    // Listen to position updates
  player.positionStream.listen((p)
    {
      setState(() => position =p );
    });

   // Listen to duration updates
  player.durationStream.listen((d)
    {
      setState(() => duration =d );
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Flutter Guys'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(formatDuration(position)),
             Slider(
                  min: 0.0,
                  max:(duration?.inSeconds ?? 0).toDouble(),
                 value: position.inSeconds.toDouble(),
                 onChanged: handleSeek),
            Text(formatDuration(duration ?? Duration.zero)),
            IconButton(
                onPressed: handlePlayPause,
                icon: Icon(player.playing ? Icons.pause : Icons.play_arrow)
            ),

          ],
        ),
      ),
    );
  }

}


