import 'dart:developer';

import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/custom_dropdown_menu.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/main_background.dart';
import 'package:deepfake/features/speech_to_speech/presentation/views/widgets/main_cards.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class SpeechViewBody extends StatelessWidget {
  const SpeechViewBody({super.key, this.recordPath});
  final String? recordPath;

  @override
  Widget build(BuildContext context) {
    final TextEditingController controller = TextEditingController();
    final Dio dio = Dio();

    // Function to send a message using an HTTP POST request via Dio.
    Future<void> sendMessage(String text) async {
      log("Sending text: $text");
      try {
        // Replace with your actual endpoint. For Android emulator use 10.0.2.2.
        final response = await dio.post(
          'http://10.0.2.2:4000/sendMessage',
          data: {'message': text},
        );
        log("Response from HTTP: ${response.data}");
      } catch (e) {
        log("Error sending message: $e");
      }
      controller.clear();
    }

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          const CustomAppbar(),
          kSizedBox73,
          MainBackground(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                kSizedBox16,
                const Padding(
                  padding: EdgeInsets.only(left: 8, right: 8),
                  child: CustomDropdownMenu(),
                ),
                MainCards(
                  recordPath: recordPath,
                ),
              ],
            ),
          ),
          kSizedBox73,
          TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: 'Enter your text here',
              border: InputBorder.none,
            ),
          ),
          ElevatedButton(
            onPressed: () {
              log("Button pressed on text field");
              if (controller.text.isNotEmpty) {
                sendMessage(controller.text);
              }
            },
            child: const Text("Convert"),
          ),
        ],
      ),
    );
  }
}
