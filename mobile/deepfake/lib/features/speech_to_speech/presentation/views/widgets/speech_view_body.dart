import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';

class SpeechViewBody extends StatelessWidget {
  const SpeechViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const CustomAppbar(),
          kSizedBox73,
          Container(
            height: MediaQuery.sizeOf(context).height * 0.8,
            width: MediaQuery.sizeOf(context).width * 0.9,
            decoration: BoxDecoration(
              color: const Color(0x00000000).withOpacity(0.2),
            ),
            child: const Column(
              children: [],
            ),
          ),
          kSizedBox73,
        ],
      ),
    );
  }
}
