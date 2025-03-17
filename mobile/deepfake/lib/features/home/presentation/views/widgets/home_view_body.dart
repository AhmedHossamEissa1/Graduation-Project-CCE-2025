import 'dart:developer';

import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/entities/user_entity.dart';
import 'package:deepfake/core/utils/helper/build_error_bar.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/features/home/presentation/manager/authorization_cubit/authorized_cubit.dart';
import 'package:deepfake/features/home/presentation/views/widgets/custom_home_card.dart';
import 'package:deepfake/features/home/presentation/views/widgets/play_video_widget.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:hive/hive.dart';
import 'package:deepfake/core/utils/models/user_model/user_model.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthorizedCubit, AuthorizedState>(
      listener: (context, state) async {
        if (state is Authorized) {
          //! Save user data in Hive here
          var box = await Hive.openBox<UserEntity>('userBox'); // Open Hive box

          final userEntity = UserEntity(
            id: state.userData.id,
            firstName: state.userData.firstName,
            lastName: state.userData.lastName,
            email: state.userData.email,
            country: state.userData.country,
            authorizedMessage: state.userData.authorizedMessage,
            password: state.userData.password,
          );
          log("Created UserEntity:");
          log("ID: ${userEntity.id}");
          log("First Name: ${userEntity.firstName}");
          log("Last Name: ${userEntity.lastName}");
          log("Email: ${userEntity.email}");
          log("Country: ${userEntity.country}");
          log("Authorized Message: ${userEntity.authorizedMessage}");
          await box.clear();
          await box.put('user', userEntity); // Store user data in Hive
          log("User stored in Hive: ${box.get('user')?.country}"); // Check if it is stored

          log("stateeeeeeeeeeeeeeeeeeeeeeeeeeee");
          log(state.userData.authorizedMessage.toString());

          log(state.userData.country.toString());
          log(state.userData.firstName.toString());
          log(state.userData.lastName.toString());
          if (state.targetRoute != null) {
            GoRouter.of(context).push(state.targetRoute!);
          }
        } else if (state is NotAuthorized) {
          buildErrorBar(context, S.of(context).not_Authorized);
          GoRouter.of(context).pushReplacement(AppRouter.kSignInView);
        }
      },
      child: ListView(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.vertical,
        children: [
          const CustomAppbar(),
          const SizedBox(height: 20),
          CustomHomeCard(
            onTap: () => verifyAuth(context, AppRouter.kDetectionView),
            img: Assets.assetsImagesLamb,
            title: S.of(context).DetectionHomeCardTitle,
            description: S.of(context).DetectionHomeCardDescription,
          ),
          CustomHomeCard(
            onTap: () => verifyAuth(context, AppRouter.kSpeechView),
            img: Assets.assetsImagesSpeak,
            title: S.of(context).SpeechToSpeechHomeCardTitle,
            description: S.of(context).SpeechToSpeechHomeCardDescription,
          ),
          CustomHomeCard(
            onTap: () => verifyAuth(context, AppRouter.kSpeechToTextView),
            img: Assets.assetsImagesSpeak,
            title: S.of(context).speech_to_text,
            description: S.of(context).speech_to_text_description,
          ),
          CustomHomeCard(
            onTap: () => verifyAuth(context, AppRouter.kTextToSpeech),
            img: Assets.assetsTextToSpeech,
            title: S.of(context).CardSpeechTitle,
            description: S.of(context).CardSpeechDescription,
          ),
          CustomHomeCard(
            onTap: () => verifyAuth(context, AppRouter.kGameView),
            img: Assets.assetsImagesGame,
            title: S.of(context).GameHomeCardTitle,
            description: S.of(context).GameHomeCardDescription,
          ),
          const PlayVideoWidget(),
        ],
      ),
    );
  }

  void verifyAuth(BuildContext context, String page) {
    context.read<AuthorizedCubit>().checkAuth(targetRoute: page);
  }
}
