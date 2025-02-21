import 'package:deepfake/core/services/shared_prefrences_single_tone.dart';
import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/features/onBoarding/presentation/views/widgets/onBoarding_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../../core/routing/app_router.dart';

class OnBoardingViewBody extends StatefulWidget {
  const OnBoardingViewBody({super.key});

  @override
  State<OnBoardingViewBody> createState() => _OnBoardingPageState();
}

class _OnBoardingPageState extends State<OnBoardingViewBody> {
  final PageController _controller = PageController();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          actions: [
            TextButton(
              onPressed: () {
                SharedPreferencesSingleton.setBool(kisOnBoardingView, true);
                GoRouter.of(context).push(AppRouter.kSignUpView);
              },
              child: Text('Skip', style: Styles.textStyle16Bold),
            )
          ],
        ),
        body: Center(
          child: PageView.builder(
              controller: _controller,
              itemCount: OnBoardingList.length,
              itemBuilder: (context, index) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    kSizedBox16,
                    //SvgPicture.asset('assets/images/onboarding_image1.svg'),
                    SvgPicture.asset(OnBoardingList[index].image),
                    kSizedBox73,
                    //slider,
                    SmoothPageIndicator(
                      controller: _controller, // PageController
                      count: 3, // Total number of pages
                      effect: CustomizableEffect(
                        activeDotDecoration: DotDecoration(
                          width: 36, // Width of the active dot
                          height: 9, // Height of the active dot
                          color: Colors.white, // Active dot color
                          borderRadius:
                              BorderRadius.circular(25), // Rounded edges
                        ),
                        dotDecoration: DotDecoration(
                          width: 9, // Width of inactive dots
                          height: 9, // Height of inactive dots
                          color: const Color(0xFFE664A0).withOpacity(0.5),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        spacing: 8.0, // Spacing between dots
                      ),
                    ),

                    kSizedBox73,
                    Text(
                      OnBoardingList[index].title,
                      style: Styles.textStyle22,
                    ),
                    kSizedBox16,
                    Text(
                      OnBoardingList[index].description,
                      style: Styles.textStyle14,
                    ),
                    kSizedBox73,
                    if (index < 2) //if index is less than 2, show the button
                      GestureDetector(
                        onTap: () {
                          _controller.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        child: const CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 28,
                          child: Icon(Icons.arrow_forward, color: Colors.black),
                        ),
                      ),
                  ],
                );
              }),
        ),
      ),
    );
  }
}
