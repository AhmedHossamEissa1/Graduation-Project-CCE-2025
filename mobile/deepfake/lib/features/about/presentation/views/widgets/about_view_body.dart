import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/features/about/presentation/views/widgets/member_list_view.dart';
import 'package:flutter/material.dart';

class AboutViewBody extends StatelessWidget {
  const AboutViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomScrollView(
      physics: BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: CustomAppbar(),
        ),
        SliverToBoxAdapter(
          child: MembersListView(),
        )
      ],
    );
  }
}
