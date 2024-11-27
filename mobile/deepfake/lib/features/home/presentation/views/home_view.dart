import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/widgets/customAppbar.dart';
import 'package:deepfake/features/home/presentation/views/widgets/home_view_body.dart';
import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xff091140),
              Color(0xff762165),
            ],
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
          ),
        ),
        child: Column(
          children: [
            // Custom AppBar with transparent background
            CustomAppbar(),

            // Main body content
            Expanded(child: HomeViewBody()),
          ],
        ),
      ),
    );
  }
}
