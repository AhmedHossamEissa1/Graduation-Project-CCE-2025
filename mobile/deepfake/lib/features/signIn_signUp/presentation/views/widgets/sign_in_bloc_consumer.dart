import 'dart:developer';

import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/services/sign_in_service.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/helper/clear_user_data.dart';
import 'package:deepfake/core/utils/models/user_model/user.dart';
import 'package:deepfake/core/widgets/custom_scaffold_massegnger.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signInCubit/signIn_cubit.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signInCubit/signIn_states.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/signIn_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';

class SignInBlocConsumer extends StatelessWidget {
  const SignInBlocConsumer({super.key});

  Future<void> handleGoogleSignIn(BuildContext context) async {
    BlocProvider.of<SigninCubit>(context).signInWithGoogle();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SigninCubit, SigninStates>(
      listener: (context, state) {
        if (state is SuccessSignIn) {
          log("✅ I am here in success sign in");
          log("User: ${state.user.email}");

          // Now safely call backend and navigate
          _handleGoogleSignInSuccess(context, state.user);
        }

        if (state is FailSignIn) {
          customScaffold(context, message: state.errorMessage);
        }
      },
      builder: (context, state) {
        if (state is LoadingSignIn) {
          return const Center(child: CircularProgressIndicator());
        }

        return SignInViewBody(
          onGoogleSignIn: () => handleGoogleSignIn(context),
          isLoading: false,
        );
      },
    );
  }

  Future<void> _handleGoogleSignInSuccess(
      BuildContext context, UserData user) async {
    if (!context.mounted) return;

    try {
        await clearUserData();
      final secureStorage = getIt<FlutterSecureStorage>();
      await secureStorage.delete(key: kUserDataKey);
      final service = getIt<SignInService>();
       final displayName = [user.firstName, user.lastName].where((s) => s?.isNotEmpty == true).join(' ');
      final success = await service.signInWithGoogle(
        context: context,
        email: user.email!,
        displayName: displayName,
        country: user.country,
        uid: user.uid!,
      );

      if (success) {
        GoRouter.of(context).pushReplacement(AppRouter.kHomeView);
      } else {
        customScaffold(context, message: "Failed to authenticate with backend");
      }
    } catch (e) {
      log("Error during Google sign-in: $e");
      customScaffold(context, message: "Error: ${e.toString()}");
    }
  }
}
