import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/features/about/presentation/views/widgets/member_item.dart';
import 'package:deepfake/features/about/presentation/views/widgets/member_list.dart';
import 'package:flutter/material.dart';

class MembersListView extends StatelessWidget {
  const MembersListView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: membersList.length,
      itemBuilder: (context, index) {
        return index == 0
            ? Column(
                children: [
                  Text("Super Visor", style: Styles.textStyle22),
                  const SizedBox(
                    height: 16,
                  ),
                  MemberItem(
                    image: membersList[index].image,
                    name: membersList[index].name,
                  ),
                  Text("Team Members", style: Styles.textStyle22),
                  const SizedBox(
                    height: 16,
                  )
                ],
              )
            : MemberItem(
                image: membersList[index].image,
                name: membersList[index].name,
              );
      },
    );
  }
}
