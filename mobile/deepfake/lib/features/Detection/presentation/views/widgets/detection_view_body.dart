import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/features/Detection/presentation/manager/load_page_cubit/load_page_cubit.dart';
import 'package:deepfake/features/Detection/presentation/views/widgets/builde_detection_card.dart';
import 'package:deepfake/features/Detection/presentation/views/widgets/results_clearAll.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/uploading/uploading_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DetectionViewBody extends StatelessWidget {
  const DetectionViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return SingleChildScrollView(
      child: Column(
        children: [
          const CustomAppbar(),
          Padding(
            padding:
                const EdgeInsets.only(top: 20, left: 10, right: 10, bottom: 30),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xff18183A).withOpacity(0.3),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
                child: Column(
                  children: [
                    BlocBuilder<UploadingCubit, UploadingState>(
                      builder: (context, uploadState) {
                        final filePath = uploadState is UploadingSuccess
                            ? uploadState.voiceModel.path
                            : null;

                        return BlocProvider(
                          create: (context) => LoadPageCubit(),
                          child: BuildDetectionCard(filePath: filePath),
                        );
                      },
                    ),
                    SizedBox(height: screenHeight * 0.025),
                  const  ResultsClearall(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
