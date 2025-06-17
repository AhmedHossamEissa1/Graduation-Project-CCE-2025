import 'dart:developer';

import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/main_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/constants.dart';
import '../../../../../generated/l10n.dart';
import '../../../../games/presentation/views/widgets/sound_player.dart';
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
  // We'll use our SoundPlayer widget for playback, so we don't need to re-implement player controls here.
  bool isPlaying = false;
  bool isPressed = false;
  String selectedCharacterId = "1"; // Default character ID

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TtsCubit(),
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
                                    log("value before function is $value");
                                    returnCharacterID(value, context);

                                    log("selectedCharacterId after function is $selectedCharacterId");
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
                                          decoration: InputDecoration(
                                            hintText:
                                                S.of(context).enterTheText,
                                            hintStyle: const TextStyle(
                                                color: Colors.grey),
                                            border: InputBorder.none,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Align(
                                      alignment: Localizations.localeOf(context)
                                                  .languageCode ==
                                              'ar'
                                          ? Alignment.bottomRight
                                          : Alignment.bottomLeft,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          foregroundColor: Colors.white,
                                          backgroundColor: Colors.black,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 20),
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            isPressed = true;
                                          });
                                          ttsCubit.sendTextToSpeechAPI(
                                            selectedCharacterId,
                                            controller.text,
                                            // user,
                                          );
                                        },
                                        child: Text(S.of(context).convert),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            kSizedBox16,
                            // Show CircularProgressIndicator while loading, and SoundPlayer after audio is fetched
                            if (isPressed)
                              if (state.isLoading)
                                const Center(
                                  child: CircularProgressIndicator(),
                                )
                              else if (state.audioUrl.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: SoundPlayer(
                                    audioUrl: state.audioUrl,
                                    onLoadingChanged: (bool loading) {
                                      // You can update a local loading flag if needed.
                                    },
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

  void returnCharacterID(String value, BuildContext context) {
    if (value == S.of(context).anwarElsadat) {
      log("value is $value and character is ${S.of(context).anwarElsadat}");
      selectedCharacterId = "1";
    } else if (value == S.of(context).amrAdeeb) {
      selectedCharacterId = "2";
    } else if (value == S.of(context).medhatShalaby) {
      selectedCharacterId = "3";
    } else if (value == S.of(context).ibrahimFayek) {
      log("value is $value and character is ${S.of(context).ibrahimFayek}");
      selectedCharacterId = "4";
    } else {
      selectedCharacterId = "1"; // Default to the first character if none match
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
