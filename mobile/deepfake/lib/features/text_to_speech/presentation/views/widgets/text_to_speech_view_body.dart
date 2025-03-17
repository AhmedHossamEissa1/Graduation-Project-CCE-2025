import 'dart:convert';
import 'package:deepfake/core/utils/entities/user_entity.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/main_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';
import '../../../../../core/utils/constants.dart';
import '../../manager/tts/tts_cubit.dart';
import '../../manager/tts/tts_state.dart';
import 'custom_dropdown_menu_tts.dart';

class TextToSpeechViewBody extends StatefulWidget {
  const TextToSpeechViewBody({super.key});

  @override
  _TextToSpeechViewBodyState createState() => _TextToSpeechViewBodyState();
}

class _TextToSpeechViewBodyState extends State<TextToSpeechViewBody> {
  final TextEditingController controller = TextEditingController();
  final AudioPlayer _audioPlayer = AudioPlayer();
  double _sliderValue = 0.0;
  bool isPlaying = false;
  bool isPressed = false;
  String selectedCharacterId = "1"; // Default character ID

  // User information (Replace with actual user data)
  final UserEntity user = UserEntity(
    id: 2,
    country: 'Egypt',
    firstName: 'kkkk',
    lastName: 'kkkk',
    email: 'kkkk@gmail.com',
    authorizedMessage: 'Authorized',
    password: '\$2b\$10\$uIzejms8QAMx7JdL.abCaufQuKkb46vX4OOsl/UmpueW13lXV35du',
  );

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
      create: (context) => TtsCubit(), // Using the new TTS Cubit
      child: BlocBuilder<TtsCubit, TtsState>(
        builder: (context, state) {
          final ttsCubit = context.read<TtsCubit>();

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
                                    selectedCharacterId = value;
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
                                          padding: const EdgeInsets.symmetric(horizontal: 20),
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            isPressed = true;
                                          });

                                          ttsCubit.sendTextToSpeechAPI(
                                            selectedCharacterId,
                                            controller.text,
                                            user,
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
                                child: Row(
                                  children: [
                                    IconButton(
                                      icon: Icon(
                                        isPlaying ? Icons.pause_circle_filled : Icons.play_circle_fill,
                                        size: 40,
                                        color: Colors.white,
                                      ),
                                      onPressed: _togglePlayPause,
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
