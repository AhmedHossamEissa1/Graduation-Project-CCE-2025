import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/features/signIn_signUp/domain/repos/social_auth_repo.dart';
import 'package:deepfake/features/signIn_signUp/presentation/manager/signUpCubit/signUp_cubit.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/widgets/sign_up_view_bloc_consumer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BlocProvider(
        create: (context) => SignUpCubit(getIt.get<SocialAuthRepo>()),
        child: const SafeArea(child: SignupViewBlocConsumer()),
      ),
    );
  }
}


