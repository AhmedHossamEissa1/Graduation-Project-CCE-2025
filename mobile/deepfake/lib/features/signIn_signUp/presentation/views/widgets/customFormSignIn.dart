import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/services/sign_in_service.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signInCubit/signIn_cubit.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/checkIcon.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/continueButton.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/emailForm.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/forgetPasswordGestureDetector.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/passwordForm.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/signUpGestureDetecture.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/sign_with_google_button.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:url_launcher/url_launcher.dart';

// void _loginWithGoogle() async {
//   final url = Uri.parse("http://192.168.1.13:4000/google");

//   try {
//     bool launched = await launchUrl(
//       url,
//       mode: LaunchMode.externalApplication,
//     );

//     if (!launched) {
//       throw 'Could not launch $url';
//     }
//   } catch (e) {
//     print("Error launching URL: $e");
//   }
// }

class Customformsignin extends StatefulWidget {
  const Customformsignin({super.key});

  @override
  State<Customformsignin> createState() => _CustomformsigninState();
}

class _CustomformsigninState extends State<Customformsignin> {
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final ValueNotifier<bool> checkController = ValueNotifier(false);

  final GlobalKey<FormState> globalKey = GlobalKey<FormState>();

  bool isLoading = false;

  Future<void> signIn(BuildContext context) async {
    isLoading = true;
    setState(() {});
    if (globalKey.currentState!.validate()) {
      final String email = emailController.text.trim();
      final String password = passwordController.text.trim();

      SignInService service = SignInService();
      bool checkLoading = await service.signIn(
          context: context, email: email, password: password);
      // UserModel? user = await getUser();
      // log(user.toString());
      if (!checkLoading) {
        isLoading = false;
        setState(() {});
      } else {
        isLoading = false;
        setState(() {});
      }
    }
    isLoading = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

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
              child: Emailform(controller: emailController, email: ""),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: Passwordform(controller: passwordController, password: ""),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    CheckIcon(controller: checkController),
                    SizedBox(width: screenWidth * 0.02),
                    Text(S.of(context).rememberme,
                        style: const TextStyle(color: Color(0xff0F1D45))),
                  ],
                ),
                const Forgetpasswordgesturedetector(),
              ],
            ),
            SizedBox(height: screenHeight * 0.05),
            GestureDetector(
              onTap: () => signIn(context),
              child: const Continuebutton(),
            ),
            SizedBox(height: screenHeight * 0.02),
            GestureDetector(
              onTap: BlocProvider.of<SigninCubit>(context).signInWithGoogle,
              child: SignWithGoogleButton(
                str: S.of(context).signInwithgoogle,
              ),
            ),
            SizedBox(
              height: screenHeight * 0.02,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(S.of(context).dontHaveAccount,
                    style: const TextStyle(color: Color(0xff0F1D45))),
                const Signupgesturedetecture(view: AppRouter.kSignUpView),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
