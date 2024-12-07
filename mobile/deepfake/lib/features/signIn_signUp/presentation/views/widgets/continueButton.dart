import 'dart:developer';

import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signInCubit/signIn_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Continuebutton extends StatelessWidget {
  const Continuebutton({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    return Container(
      child: Center(
        child: Text("Continue", style: Styles.textStyle14),
      ),
      width: screenWidth * 0.85,
      height: screenheight * 0.065,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        gradient: kGradientButton,
      ),
    );
  }
}
