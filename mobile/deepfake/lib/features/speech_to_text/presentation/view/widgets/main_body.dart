import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
// import 'package:speech_to_text_btn/speech_to_text_btn.dart';

class MainBody extends StatefulWidget {
  const MainBody({
    super.key,
    required this.height,
  });

  final double height;

  @override
  State<MainBody> createState() => _MainBodyState();
}

class _MainBodyState extends State<MainBody> {
  String _recognizedText = S.current.start;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        kSizedBox16,
        kSizedBox16,
        Container(
          width: double.infinity,
          height: widget.height * 0.5,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 16),
            child: SelectableText(
              _recognizedText,
              style: Styles.textStyle16Bold.copyWith(
                color: Colors.black,
              ),
            ),
          ),
        ),
        kSizedBox16,
        // Center(
        //   child: SpeechToTextBtn(
        //     isEnglish: false,
        //     startedRecordChild: const CircleAvatar(
        //       backgroundColor: Colors.white,
        //       child: Center(
        //         child: Icon(Icons.mic,
        //             color: Color.fromARGB(255, 194, 30, 18), size: 40),
        //       ),
        //     ),
        //     stopedRecordChild: const CircleAvatar(
        //       backgroundColor: Colors.white,
        //       child: Center(
        //         child: Icon(Icons.mic_none, color: kGreenColor, size: 40),
        //       ),
        //     ),
        //     theText: (value) {
        //       setState(() {
        //         _recognizedText = value;
        //       });
        //     },
        //   ),
        // ),
        kSizedBox16,
      ],
    );
  }
}
