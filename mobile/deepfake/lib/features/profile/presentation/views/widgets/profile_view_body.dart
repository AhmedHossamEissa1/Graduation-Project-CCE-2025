import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/gradient_background.dart';
import 'package:deepfake/features/profile/presentation/views/widgets/profile_item.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProfileViewBody extends StatelessWidget {
  const ProfileViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    return GradientBackground(
        child: Center(
      child: Column(
        children: [
          SizedBox(
            height: screenheight * 0.08,
          ),
          Text(
            "Profile",
            style: Styles.textStyle24.copyWith(fontWeight: FontWeight.w300),
          ),
          SizedBox(
            height: screenheight * 0.05,
          ),
          Row(
            children: [
              SizedBox(
                width: screenWidth * 0.06,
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
                    style: Styles.textStyle16
                        .copyWith(fontWeight: FontWeight.w400),
                  ),
                  Text(
                    "Egypt",
                    style: Styles.textStyle16.copyWith(
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
              SizedBox(
                width: screenWidth * 0.25,
              ),
              GestureDetector(
                onTap: () {},
                child: Icon(
                  size: 30,
                  Icons.settings,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          SizedBox(
            height: screenheight * 0.03,
          ),
          Divider(
            color: Colors.white,
            thickness: 2,
          ),
          SizedBox(
            height: screenheight * 0.03,
          ),
          ProfileItem(
            txt: "Email",
            icon: Icons.email_outlined,
            onTap: () {},
          ),
          ProfileItem(
            txt: "Phone Number",
            icon: Icons.phone_outlined,
            onTap: () {},
          ),
          ProfileItem(
            txt: "Payment Methods",
            icon: Icons.payment_outlined,
            onTap: () {},
          ),
          ProfileItem(
            txt: "Help Centre",
            icon: Icons.help_center_outlined,
            onTap: () {},
          ),
          ProfileItem(
            txt: "FAQ",
            icon: Icons.info_outline,
            onTap: () {},
          ),
          ProfileItem(
            txt: "Contact Us",
            icon: Icons.contact_support,
            onTap: () {},
          ),
          ProfileItem(
            txt: "Log Out",
            icon: Icons.logout_outlined,
            onTap: () {},
          ),
        ],
      ),
    ));
  }
}
