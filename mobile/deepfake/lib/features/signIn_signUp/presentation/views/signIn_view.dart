import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/features/signIn_signUp/domain/repos/social_auth_repo.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signInCubit/signIn_cubit.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signInCubit/signIn_states.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/signIn_view_body.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/sign_in_bloc_consumer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInView extends StatelessWidget {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BlocProvider(
        create: (context) => SigninCubit(getIt.get<SocialAuthRepo>()),
        child: const SafeArea(
          child: SignInBlocConsumer(),
        ),
      ),
    );
  }
}


