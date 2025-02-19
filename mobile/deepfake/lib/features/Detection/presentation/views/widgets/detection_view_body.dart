import 'package:deepfake/core/utils/constants.dart';
import 'package:deepfake/core/utils/helper/get_cards.dart';
import 'package:deepfake/core/utils/helper/pick_audio.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/core/widgets/custom_buttons.dart';
import 'package:deepfake/core/widgets/custom_card.dart';
import 'package:deepfake/core/widgets/custom_scaffold_massegnger.dart';
import 'package:deepfake/features/Detection/Data/Models/sound_card_model.dart';
import 'package:deepfake/features/Detection/Data/services/detection_service.dart';
import 'package:deepfake/features/Detection/presentation/manager/detection_cubit/detection_cubit.dart';
import 'package:deepfake/features/Detection/presentation/manager/detection_cubit/detection_states.dart';
import 'package:deepfake/features/Detection/presentation/views/widgets/sound_card.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/uploading/uploading_cubit.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path/path.dart' as p; // Import this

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
                      builder: (context, state) {
                        String? filePath;

                        if (state is UploadingSuccess) {
                          filePath =
                              state.filePath; // Extract correct file path
                        }

                        return CustomCard(
                          cardId: "card1",
                          onPressed: () {
                            // log("card id 1");
                            BlocProvider.of<UploadingCubit>(context)
                                .upload("card1");
                            audioPicker();
                          },
                          cardModel: getCardDetectionUploadModel(context),
                          customButton: CustomButton(
                            onPressed: () async {
                              if (filePath != null) {
                                try {
                                  // Convert file to FormData
                                  FormData formData = FormData.fromMap({
                                    "audio": await MultipartFile.fromFile(
                                        filePath,
                                        filename: p.basename(filePath)),
                                  });

                                  // Send the request using Dio
                                  Response response = await Dio().post(
                                    "http://10.0.2.2:4000/predict", // Replace with actual backend endpoint
                                    data: formData,
                                    options: Options(
                                      headers: {
                                        "Content-Type": "multipart/form-data"
                                      },
                                    ),
                                  );

                                  // Assuming the backend response contains prediction and confidence_score in JSON format
                                  var prediction = response.data[
                                      'prediction']; // Extract prediction from response
                                  var confidenceScore = response.data[
                                      'confidence_score']; // Extract confidence score

                                  // Update the UI with the prediction result
                                  BlocProvider.of<DetectionCubit>(context)
                                      .addAudio(filePath, prediction);
                                } catch (e) {
                                  // Handle error
                                }
                              }
                            },
                            text: S.of(context).detect,
                          ),
                        );
                      },
                    ),

                    // --------------- results //------------

                    SizedBox(height: screenHeight * 0.025),
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              S.of(context).results,
                              style: Styles.textStyle16
                                  .copyWith(fontWeight: FontWeight.w700),
                            ),
                            GestureDetector(
                              onTap: () {
                                BlocProvider.of<DetectionCubit>(context)
                                    .clearAudios();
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
                        SizedBox(
                          height: screenHeight * 0.4, // Prevents layout issues
                          child: BlocBuilder<DetectionCubit, DetectionStates>(
                            builder: (context, state) {
                              if (state is DetectionLoading) {
                                return CircularProgressIndicator();
                              }
                              if (state is AudioLoaded &&
                                  state.audios.isNotEmpty) {
                                return ListView.builder(
                                  itemCount: state.audios.length,
                                  itemBuilder: (context, index) {
                                    final audio = state.audios[index];
                                    final String fileName =
                                        p.basenameWithoutExtension(audio
                                            .filePath); // Extract file name

                                    return Column(
                                      children: [
                                        Text(fileName,
                                            style:
                                                TextStyle(color: Colors.white)),
                                        Text(
                                          audio.timestamp.toString(),
                                          style: Styles.textStyle18
                                              .copyWith(color: Colors.red),
                                        ), // Display timestamp
                                        Text(
                                            audio.prediction ??
                                                'No prediction available',
                                            style: TextStyle(
                                                color:
                                                    audio.prediction == 'Real'
                                                        ? Colors.green
                                                        : Colors.red)),
                                        SizedBox(
                                          height: 50,
                                        ), // Display prediction
                                        // Display confidence score
                                      ],
                                    );
                                  },
                                );
                              }
                              return Center(
                                  child: Text("No audio detected yet."));
                            },
                          ),
                        ),
                      ],
                    ),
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
