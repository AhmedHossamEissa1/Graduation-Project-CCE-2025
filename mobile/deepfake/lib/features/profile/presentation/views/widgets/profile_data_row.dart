import 'dart:developer';

import 'package:deepfake/core/utils/app_images.dart';
import 'package:deepfake/core/utils/entities/user_entity.dart';
import 'package:deepfake/core/utils/helper/get_user_data.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ProfileDataRow extends StatefulWidget {
  const ProfileDataRow({super.key});

  @override
  State<ProfileDataRow> createState() => _ProfileDataRowState();
}

class _ProfileDataRowState extends State<ProfileDataRow> {
  late Future<UserEntity?> _userDataFuture;

  @override
  void initState() {
    super.initState();
    _userDataFuture = getUserData();
  }

  void _refreshUserData() {
    setState(() {
      _userDataFuture = getUserData();
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(width: 12),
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
            SizedBox(width: screenWidth * 0.06),
            FutureBuilder<UserEntity?>(
              future: _userDataFuture,
              builder: (context, snapshot) {
                log("ProfileDataRow - Connection state: ${snapshot.connectionState}");
                log("ProfileDataRow - Has data: ${snapshot.hasData}");
                log("ProfileDataRow - Data: ${snapshot.data?.firstName}");
                log("ProfileDataRow - Error: ${snapshot.error}");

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

                // Handle error case
                if (snapshot.hasError) {
                  log("Error in ProfileDataRow FutureBuilder: ${snapshot.error}");
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: _refreshUserData,
                        child: Text(
                          "Tap to refresh",
                          style: Styles.textStyle16
                              .copyWith(fontWeight: FontWeight.w400),
                        ),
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
                final user = snapshot.data;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user?.firstName ?? "User",
                      style: Styles.textStyle16
                          .copyWith(fontWeight: FontWeight.w400),
                    ),
                    Text(
                      user?.country ?? S.of(context).egypt,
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
          onTap: _refreshUserData, // Add refresh on tap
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
