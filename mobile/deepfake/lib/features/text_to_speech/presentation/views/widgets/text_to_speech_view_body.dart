import 'dart:convert';
import 'package:deepfake/core/utils/entities/user_entity.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/main_background.dart';
import 'package:deepfake/features/text_to_speech/presentation/manager/tts/tts_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';
import '../../../../../core/utils/constants.dart';
import '../../../../../core/utils/entities/user_methods.dart';
import '../../../../games/presentation/manager/gaming/game_cubit.dart';
import '../../../../games/presentation/manager/gaming/game_state.dart';
import '../../manager/tts/tts_cubit.dart';
import 'custom_dropdown_menu_tts.dart';


class TextToSpeechViewBody extends StatefulWidget {
  const TextToSpeechViewBody({super.key});

  @override
  _TextToSpeechViewBodyState createState() => _TextToSpeechViewBodyState();
}

class _TextToSpeechViewBodyState extends State<TextToSpeechViewBody> {
  final TextEditingController controller = TextEditingController();
  final AudioPlayer _audioPlayer = AudioPlayer(); // Player for TTS
  double _sliderValue = 0.0;
  bool isPlaying = false;
  bool isPressed = false;
  final double audioDuration = 88.0; // Example duration (1:28)
  String selectedCharacterId = "1"; // Default character ID

  void _togglePlayPause() async {
    if (_audioPlayer.playing) {
      await _audioPlayer.pause();
      setState(() {
        isPlaying = false;
      });
    } else {
      await _audioPlayer.play();
      setState(() {
        isPlaying = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TtsCubit(), // Change this if using a different Cubit for TTS
      child: BlocBuilder<TtsCubit, TtsState>(
        builder: (context, state) {
          final cubit = context.read<TtsCubit>();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomAppbar(),
              kSizedBox73,
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: MainBackground(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: IntrinsicHeight(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            kSizedBox16,
                            Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: CustomDropdownMenuTTS(
                                onchanged: (String value) {
                                  setState(() {
                                    selectedCharacterId = value; // Update character ID
                                  });
                                },
                              ),
                            ),
                            kSizedBox73,
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: Colors.black),
                                  color: Colors.white,
                                ),
                                width: double.infinity,
                                height: 200,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: TextFormField(
                                          controller: controller,
                                          maxLines: 10,
                                          decoration: const InputDecoration(
                                            hintText: 'Enter The Text',
                                            hintStyle: TextStyle(color: Colors.grey),
                                            border: InputBorder.none,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Align(
                                      alignment: Alignment.bottomLeft,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          foregroundColor: Colors.white,
                                          backgroundColor: Colors.black,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          padding: const EdgeInsets.only(left: 20, right: 20),
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            isPressed = true;
                                          });

                                          cubit.sendTextToSpeechAPI(
                                              selectedCharacterId,
                                            controller.text,
                                              UserEntity(
                                                  id: 6,
                                                  country: 'Egypt',
                                                  firstName: 'mohame',
                                                  lastName: 'emad',
                                                  email: 'mo@gmail.com',
                                                  authorizedMessage: 'Authorized',
                                                  password: '\$2b\$10\$wSnO9LU07uKdKVVE6Q9.TO0wJBxS/NjgBA7sHcvuYr0PihkwfNQcG'
                                              ),

                                          );
                                        },
                                        child: const Text('Convert'),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            kSizedBox16,
                            if (isPressed && state.audioUrl.isNotEmpty)
                              Container(
                                padding: const EdgeInsets.all(10.0),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        IconButton(
                                          icon: Icon(
                                            isPlaying
                                                ? Icons.pause_circle_filled
                                                : Icons.play_circle_fill,
                                            size: 40,
                                            color: Colors.white,
                                          ),
                                          onPressed: _togglePlayPause,
                                        ),
                                        Expanded(
                                          child: Slider(
                                            activeColor: Colors.white,
                                            value: _sliderValue,
                                            min: 0.0,
                                            max: audioDuration,
                                            onChanged: (value) {
                                              setState(() {
                                                _sliderValue = value;
                                              });
                                            },
                                          ),
                                        ),
                                        Text(
                                          "${(_sliderValue.toInt() ~/ 60)}:${(_sliderValue.toInt() % 60).toString().padLeft(2, '0')} / 1:28",
                                          style: const TextStyle(color: Colors.white),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }
}
