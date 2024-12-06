// import 'package:flutter/material.dart';

// class PlaySound extends StatelessWidget {
//   const PlaySound({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return  Padding(
//       padding: const EdgeInsets.only(left: 0, right: 8),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Row(
//             children: [
//               Expanded(
//                 child: SliderTheme(
//                   data: SliderTheme.of(context).copyWith(
//                     activeTrackColor: Colors.white,
//                     inactiveTrackColor: Colors.grey.shade800,
//                     thumbColor: Colors.white,
//                     thumbShape:
//                         const RoundSliderThumbShape(enabledThumbRadius: 8.0),
//                     trackHeight: 4.0,
//                   ),
//                   child: Slider(
//                     min: 0.0,
//                     max: duration.inSeconds.toDouble(),
//                     value: position.inSeconds.toDouble(),
//                     onChanged: handleSeek,
//                   ),
//                 ),
//               ),
//               Text(
//                 formatDuration(position),
//                 style: Styles.textStyle16Regular,
//               ),
//               Text(
//                 "/",
//                 style: Styles.textStyle16Regular.copyWith(color: Colors.grey),
//               ),
//               Text(
//                 formatDuration(duration),
//                 style: Styles.textStyle16Regular.copyWith(color: Colors.grey),
//               ),
//             ],
//           ),
//           IconButton(
//             icon: (player.playing
//                 ? const AudioPlayPause(
//                     icon: Assets.assetsImagesSpeechPause,
//                   )
//                 : const AudioPlayPause(
//                     icon: Assets.assetsImagesSpeechPlayAudio,
//                   )),
//             onPressed: handlePlayPause,
//           ),
//         ],
//       ), // Column
//     );
//   }
// }