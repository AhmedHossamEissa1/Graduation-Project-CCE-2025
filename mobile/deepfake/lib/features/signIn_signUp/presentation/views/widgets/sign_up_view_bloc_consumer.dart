import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/widgets/custom_modal_progress_hud.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signUpCubit/signUp_cubit.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signUpCubit/signUp_states.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/signUp_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SignupViewBlocConsumer extends StatelessWidget {
  const SignupViewBlocConsumer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignUpCubit, SignUpStates>(builder: (context, state) {
      if (state is LoadingSignUp) {
        return CustomModalProgressHud(
            isLoading: state is LoadingSignUp,
            child: const CircularProgressIndicator());
      }
      return const SignUpViewBody();
    }, listener: (context, state) {
      if (state is SuccessSignUp) {
        // Handle successful sign-up, e.g., navigate to home screen
        GoRouter.of(context).pushReplacement(AppRouter.kHomeView);
      }
      if (state is FailSignUp) {
        // Show error message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(state.errorMessage)),
        );
      }
    });
  }
}
