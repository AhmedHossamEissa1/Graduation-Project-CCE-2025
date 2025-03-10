import 'package:deepfake/core/utils/styles.dart';
import 'package:flutter/material.dart';

class CustomHomecard extends StatelessWidget {
  final String img;
  final String title;
  final String description;
  final void Function()? onTap;
  const CustomHomecard({
    super.key,
    required this.img,
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.sizeOf(context).width;
    double screenheight = MediaQuery.sizeOf(context).height;
    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: GestureDetector(
        onTap: onTap,
        child: Center(
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 0.5),
              borderRadius: BorderRadius.circular(5),
            ),
            width: screenWidth * .89,
            height: screenheight * .35,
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
