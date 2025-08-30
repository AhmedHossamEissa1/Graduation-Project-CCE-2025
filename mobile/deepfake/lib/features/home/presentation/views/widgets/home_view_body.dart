import 'dart:convert';
import 'dart:developer';

import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/entities/user_entity.dart';
import 'package:deepfake/core/utils/helper/build_error_bar.dart';
import 'package:deepfake/core/utils/helper/clear_user_data.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/features/home/presentation/manager/authorization_cubit/authorized_cubit.dart';
import 'package:deepfake/features/home/presentation/views/widgets/custom_home_card.dart';
import 'package:deepfake/features/home/presentation/views/widgets/play_video_widget.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
     var secureStorage = getIt<FlutterSecureStorage>();

    return BlocListener<AuthorizedCubit, AuthorizedState>(
      listener: (context, state) async {
        if (state is Authorized) {
          //! Save user data in Hive here
          clearUserData();

          final userEntity = UserEntity(
            id: state.userData.id,
            firstName: state.userData.firstName,
            lastName: state.userData.lastName,
            email: state.userData.email,
            country: state.userData.country,
            authorizedMessage: state.userData.authorizedMessage,
            password: state.userData.password,
          );

          log("User Entity: ${userEntity.toJson()}");
          final userJson = jsonEncode(userEntity.toJson());


          // Store user data securely
          await secureStorage.write(key: kUserDataKey, value: userJson);

          final storedData = await secureStorage.read(key: kUserDataKey);
          if (storedData != null) {
            log("User data retrieved successfully");
          }
          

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
            onTap: () => verifyAuth(context, AppRouter.kTextToSpeech),
            img: Assets.assetsImagesTextToSpeech,
            title: S.of(context).TextToSpeechHomeCardTitle,
            description: S.of(context).TextToSpeechHomeCardDescription,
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
