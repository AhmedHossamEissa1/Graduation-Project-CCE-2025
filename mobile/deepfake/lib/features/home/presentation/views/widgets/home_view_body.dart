import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Row(
              children: [
                Image.asset('assets/images/home_speech_icon.svg'),
              ],
            ),
            Row(
              children: [],
            )
          ],
        ),
      ),
      body:
          Center(child: SvgPicture.asset('assets/images/home_speech_icon.svg')),
    );
  }
}
