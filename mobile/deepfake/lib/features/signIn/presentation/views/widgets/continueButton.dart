import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/features/signIn/presentation/manager/signInCubit/signIn_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Continuebutton extends StatelessWidget {
  final String email;
  final String password;
  const Continuebutton({super.key, required this.email, required this.password});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: ()async {
 
      await  BlocProvider.of<SigninCubit>(context)
            .signInFun(email: email, password: password);
      },
      child: Container(
        child: Center(
          child: Text("Continue", style: Styles.textStyle14),
        ),
        width: screenWidth * 0.85,
        height: screenheight * 0.065,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          gradient: kGradientButton,
        ),
      ),
    );
  }
}
