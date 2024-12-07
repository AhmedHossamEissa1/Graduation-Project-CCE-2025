import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signInCubit/signIn_cubit.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signInCubit/signIn_states.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signUpCubit/signUp_cubit.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signUpCubit/signUp_states.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/checkIcon.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/continueButton.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/countryForm.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/emailForm.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/forgetPasswordGestureDetector.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/passwordForm.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/signUpGestureDetecture.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class CustomformsignUp extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;
  String? email;
  String? passwrod;
  String? country;
  CustomformsignUp({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    GlobalKey<FormState> globalKey = GlobalKey();
    return BlocConsumer<SignUpCubit, SignUpStates>(
      listener: (BuildContext context, SignUpStates state) {
        if (state is LoadingSignUp) {
          isLoading = true;
        }
        if (state is SuccessSignUp) {
          isLoading = false;
          GoRouter.of(context).push(AppRouter.kHomeView);
        } else if (state is FailSignUp) {
          isLoading = false;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Colors.red,
              content: Text("Wrong email or password"),
            ),
          );
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          blur: 1,
          color: Colors.transparent,
          inAsyncCall: isLoading,
          child: Form(
            key: globalKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: Emailform(
                    controller: emailController,
                    email: emailController.text,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  child: Passwordform(
                    controller: passwordController,
                    password: passwordController.text,
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Countryform(),
                SizedBox(
                  height: 20,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CheckIcon(),
                    SizedBox(
                      width: 30,
                    ),
                    SizedBox(
                      width: 260,
                      child: Text(
                          '"I am 13 years of age or older and agree to the terms of the Steam Subscriber Agreement and the Valve Privacy Policy."'),
                    )
                  ],
                ),
                SizedBox(
                  height: 40,
                ),
                GestureDetector(
                  
                     onTap: () {
                    if (globalKey.currentState!.validate()) {
                      final email = emailController.text.trim();
                      final password = passwordController.text.trim();
                      BlocProvider.of<SignUpCubit>(context)
                          .signUpFun(email: email, password: password);
                    }
                  },
                  child: Continuebutton()),
              ],
            ),
          ),
        );
      },
    );
  }
}
