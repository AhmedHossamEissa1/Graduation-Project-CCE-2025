import 'dart:developer';

import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/helper/build_error_bar.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/features/home/presentation/manager/authorization_cubit/authorized_cubit.dart';
import 'package:deepfake/features/home/presentation/views/widgets/custom_home_card.dart';
import 'package:deepfake/features/home/presentation/views/widgets/play_video_widget.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthorizedCubit, AuthorizedState>(
      listener: (context, state) {
        if (state is Authorized) {
          //! save user data in hive here
          // state.userData; //? in utils user Entity where you make hive
          log("in home view body");
          log(state.userData.authorizedMessage.toString());
          log(state.userData.country.toString());
          log(state.userData.firstName.toString());
          log(state.userData.lastName.toString());
          log(state.userData.id.toString());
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
          const SizedBox(
            height: 20,
          ),
          CustomHomeCard(
            onTap: () {
              // log("click");
              verifyAuth(context, AppRouter.kDetectionView);
            },
            img: Assets.assetsImagesLamb,
            title: S.of(context).DetectionHomeCardTitle,
            description: S.of(context).DetectionHomeCardDescription,
          ),
          CustomHomeCard(
            onTap: () {
              // log("click");
              verifyAuth(context, AppRouter.kSpeechView);
            },
            img: Assets.assetsImagesSpeak,
            title: S.of(context).SpeechToSpeechHomeCardTitle,
            description: S.of(context).SpeechToSpeechHomeCardDescription,
          ),
          CustomHomeCard(
            onTap: () {
              verifyAuth(context, AppRouter.kSpeechToTextView);
            },
            img: Assets.assetsImagesSpeak,
            title: S.of(context).speech_to_text,
            description: S.of(context).speech_to_text_description,
          ),
          CustomHomeCard(
            onTap: () {
              // log("click");
              verifyAuth(context, AppRouter.kTextToSpeech);
            },
            img: Assets.assetsTextToSpeech,
            title: S.of(context).CardSpeechTitle,
            description: S.of(context).CardSpeechDescription,
          ),
          CustomHomeCard(
            onTap: () {
              verifyAuth(context, AppRouter.kGameView);
            },
            img: Assets.assetsImagesGame,
            title: S.of(context).GameHomeCardTitle,
            description: S.of(context).GameHomeCardDescription,
          ),
          const PlayVideoWidget()
        ],
      ),
    );
  }

  void verifyAuth(BuildContext context, String page) {
    context.read<AuthorizedCubit>().checkAuth(
          targetRoute: page,
        );
  }
}
