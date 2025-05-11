import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/entities/user_entity.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hive/hive.dart';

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
                  bottom: 0,
                  right: 0,
                  child: CircleAvatar(
                    radius: 14,
                    backgroundColor: Colors.white,
                    child: GestureDetector(
                      onTap: () {},
                      child: SvgPicture.asset(Assets.assetsImagesEdit),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              width: screenWidth * 0.06,
            ),
            FutureBuilder<String>(
              future: getUserData(),
              builder: (context, snapshot) {
                // Display loading indicator while waiting
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Loading...",
                        style: Styles.textStyle16
                            .copyWith(fontWeight: FontWeight.w400),
                      ),
                      Text(
                        S.of(context).egypt,
                        style: Styles.textStyle16.copyWith(
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  );
                }

                // Display name if data is available
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      snapshot.data ?? "User",
                      style: Styles.textStyle16
                          .copyWith(fontWeight: FontWeight.w400),
                    ),
                    Text(
                      S.of(context).egypt,
                      style: Styles.textStyle16.copyWith(
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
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

  Future<String> getUserData() async {
    var box = await Hive.openBox<UserEntity>('userBox');
    String firstName = box.get('user')?.firstName ?? "";
    String lastName = box.get('user')?.lastName ?? "";
    String capitalize(String s) =>
        s.isNotEmpty ? '${s[0].toUpperCase()}${s.substring(1)}' : s;
    return "${capitalize(firstName)} ${capitalize(lastName)}".trim();
  }
}
