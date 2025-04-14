import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/features/Detection/presentation/manager/detection_cubit/detection_cubit.dart';
import 'package:deepfake/features/Detection/presentation/views/widgets/detection_list_view.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ResultsClearall extends StatelessWidget {
  const ResultsClearall({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              S.of(context).results,
              style: Styles.textStyle16.copyWith(fontWeight: FontWeight.w700),
            ),
            GestureDetector(
              onTap: () {
                BlocProvider.of<DetectionCubit>(context).clearAudios();
              },
              child: Text(
                S.of(context).clearAll,
                style: Styles.textStyle16.copyWith(
                  decoration: TextDecoration.underline,
                  decorationColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: screenHeight * 0.03),
        DetectionListView(),
      ],
    );
  }
}
