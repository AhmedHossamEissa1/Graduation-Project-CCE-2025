import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ProfileDataRow extends StatelessWidget {
  const ProfileDataRow({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(
              width: 12,
            ),
            Stack(
              children: [
                SizedBox(
                  width: 70,
                  child: Image.asset(Assets.assetsImagesAboutAhmedHossam),
                ),
                Positioned(
                    bottom: 0, // Adjust positioning
                    right: 0, // Adjust positioning
                    child: CircleAvatar(
                      radius: 14, // Adjust size for the icon container
                      backgroundColor: Colors.white,
                      child: GestureDetector(
                        onTap: () {},
                        child: SvgPicture.asset(Assets.assetsImagesEdit),
                      ),
                    )),
              ],
            ),
            SizedBox(
              width: screenWidth * 0.06,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Ahmed Hossam",
                  style:
                      Styles.textStyle16.copyWith(fontWeight: FontWeight.w400),
                ),
                Text(
                  S.of(context).egypt,
                  style: Styles.textStyle16.copyWith(
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
        ),
        // SizedBox(
        //   width: screenWidth * 0.2,
        // ),
        GestureDetector(
          onTap: () {},
          child: IconButton(
            icon: const Icon(Icons.settings),
            iconSize: 30,
            color: Colors.white,
            onPressed: () {},
          ),
        ),
      ],
    );
  }
}
