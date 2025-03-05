import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/custom_dropdown_menu.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/main_background.dart';
import 'package:flutter/material.dart';
import '../../../../../core/utils/constants.dart';

class TextToSpeechViewBody extends StatefulWidget {
  const TextToSpeechViewBody({super.key});

  @override
  _TextToSpeechViewBodyState createState() => _TextToSpeechViewBodyState();
}

class _TextToSpeechViewBodyState extends State<TextToSpeechViewBody> {
  final TextEditingController controller = TextEditingController();
  double _sliderValue = 0.0;
  bool isPlaying = false;
  final double audioDuration = 88.0; // 1:28 in seconds

  void _togglePlayPause() {
    setState(() {
      isPlaying = !isPlaying;
    });
  }

  @override
  Widget build(BuildContext context) {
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
                        child: CustomDropdownMenu(onchanged: (String value) {  },),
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
                              // Added Expanded to prevent overflow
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
                                child: IconButton(
                                  icon: const Icon(Icons.play_circle_fill,
                                      size: 40, color: Colors.black),
                                  onPressed: () {},
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      kSizedBox16,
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
  }
}