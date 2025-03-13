import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/core/repos/auth_repo/auth_repo.dart';
import 'package:deepfake/core/widgets/gradient_background.dart';
import 'package:deepfake/features/home/presentation/manager/authorization_cubit/authorized_cubit.dart';
import 'package:deepfake/features/home/presentation/views/widgets/home_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: BlocProvider(
          create: (context) => AuthorizedCubit(
            getIt.get<AuthRepo>(),
          ),
          child: const SafeArea(
            child: HomeViewBody(),
          ),
        ),
      ),
    );
  }
}



// خليها علشان لو قرننا نستخدمها بعدين
// LinearGradient(
//             colors: [
//               Color(0xff091140),
//               Color(0xff762165),
//             ],
//             begin: Alignment.bottomLeft,
//             end: Alignment.topRight,
//           ),