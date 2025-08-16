import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signInCubit/signIn_cubit.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signInCubit/signIn_states.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/signIn_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SignInBlocConsumer extends StatelessWidget {
  const SignInBlocConsumer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SigninCubit, SigninStates>(
      listener: (context, state) {
              if (state is SuccessSignIn) {
          // Handle successful sign-up, e.g., navigate to home screen
          GoRouter.of(context).pushReplacement(AppRouter.kHomeView);
        }
        if (state is FailSignIn) {
          // Show error message
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage)),
          );
        }
      },
      builder: (context, state) {
        if (state is LoadingSignIn) {
          return const Center(child: CircularProgressIndicator());
          
        }
        return const SignInViewBody();
      },
    );
  }
}
