import 'package:deepfake/core/auth_cubit/auth_cubit.dart';
import 'package:deepfake/core/routing/app_router.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/features/signIn_signUp/presentation/views/signIn_view.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:go_router/go_router.dart';

class CustomHomeCard extends StatelessWidget {
  final String img;
  final String title;
  final String description;
  final void Function()? onTap;
  const CustomHomeCard({
    super.key,
    required this.img,
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.sizeOf(context).width;
    double screenHeight = MediaQuery.sizeOf(context).height;
    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: GestureDetector(
        onTap: BoolManager().authValue
            ? onTap
            : () => GoRouter.of(context).push(AppRouter.kSignInView),
        child: Center(
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 0.5),
              borderRadius: BorderRadius.circular(5),
            ),
            width: screenWidth * .89,
            height: screenHeight * .35,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: Image.asset(
                    img,
                  ),
                ),
                Text(
                  title,
                  style:
                      Styles.textStyle16.copyWith(fontWeight: FontWeight.w700),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    textAlign: TextAlign.center,
                    description,
                    style: Styles.textStyle14
                        .copyWith(fontWeight: FontWeight.w400),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
