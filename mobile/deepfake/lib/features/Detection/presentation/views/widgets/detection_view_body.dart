import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/core/widgets/custom_scaffold_massegnger.dart';
import 'package:deepfake/features/Detection/presentation/manager/load_page_cubit/load_page_cubit.dart';
import 'package:deepfake/features/Detection/presentation/views/widgets/build_detection_card.dart';
import 'package:deepfake/features/Detection/presentation/views/widgets/detection_list_view.dart';
import 'package:deepfake/features/Detection/presentation/views/widgets/results_clearAll.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/uploading/uploading_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DetectionViewBody extends StatefulWidget {
  const DetectionViewBody({super.key});

  @override
  State<DetectionViewBody> createState() => _DetectionViewBodyState();
}

class _DetectionViewBodyState extends State<DetectionViewBody> {
  String? resultMessage;

  void handleResult(String result) {
    setState(() {
      resultMessage = result;
    });

    // Optional: show a Snackbar or dialog
    if (result == "No internet connection" ||
        result == "Unexpected error occurred") {
      customScaffold(context, message: result);
    }
  }

  @override
  Widget build(BuildContext context) {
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
                            ? uploadState.voiceModel.originalPath
                            : null;

                        return BlocProvider(
                          create: (_) => LoadPageCubit(),
                          child: BuildDetectionCard(
                            filePath: filePath,
                            onResult: handleResult, // 👈 pass it here
                          ),
                        );
                      },
                    ),
                    SizedBox(height: screenHeight * 0.025),
                    const ResultsClearall(),
                      //here !!!!
                     DetectionListView(),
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
