import 'dart:convert';
import 'dart:developer';

import 'package:cookie_jar/cookie_jar.dart';
import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/core/utils/entities/user_entity.dart';
import 'package:deepfake/core/utils/entities/user_methods.dart';
import 'package:deepfake/core/utils/helper/get_cards.dart';
import 'package:deepfake/core/utils/helper/pick_audio.dart';
import 'package:deepfake/core/utils/helper/return_date_now.dart';
import 'package:deepfake/core/utils/styles.dart';
import 'package:deepfake/core/widgets/custom_appbar.dart';
import 'package:deepfake/core/widgets/custom_buttons.dart';
import 'package:deepfake/core/widgets/custom_card.dart';
import 'package:deepfake/features/Detection/presentation/manager/detection_cubit/detection_cubit.dart';
import 'package:deepfake/features/Detection/presentation/manager/detection_cubit/detection_states.dart';
import 'package:deepfake/features/Detection/presentation/manager/load_page_cubit/load_page_cubit.dart';
import 'package:deepfake/features/Detection/presentation/manager/load_page_cubit/load_page_states.dart';
import 'package:deepfake/features/Detection/presentation/views/widgets/audio_file_widget.dart';
import 'package:deepfake/features/speech_to_speech/presentation/manager/uploading/uploading_cubit.dart';
import 'package:deepfake/generated/l10n.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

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
                          child: BlocBuilder<LoadPageCubit, LoadPageStates>(
                            builder: (context, loadState) {
                              return CustomCard(
                                cardId: "card1",
                                onPressed: () {
                                  BlocProvider.of<UploadingCubit>(context)
                                      .upload("card1");
                                  audioPicker();
                                },
                                cardModel: getCardDetectionUploadModel(context),
                                customButton: loadState is Loading
                                    ? const CustomButton(
                                        child: CircularProgressIndicator(
                                            color: Colors.black))
                                    : CustomButton(
                                        onPressed: () async {
                                          if (filePath != null) {
                                            BlocProvider.of<LoadPageCubit>(
                                                    context)
                                                .setLoading(true);

                                            try {
                                              // Get user data from Hive
                                              UserEntity? user =
                                                  await getUser();
                                              if (user == null) {
                                                log("User not found in Hive");
                                                return;
                                              }

                                              // Set up Dio with cookie management
                                              final dio = Dio(BaseOptions(
                                                  baseUrl:
                                                      "http://10.0.2.2:4000"));
                                              final dir =
                                                  await getApplicationDocumentsDirectory();
                                              final cookieJar =
                                                  getIt<PersistCookieJar>(
                                                      param1: FileStorage(
                                                          dir.path));
                                              dio.interceptors.add(
                                                  CookieManager(cookieJar));

                                              // Load cookies for the request
                                              final cookies = await cookieJar
                                                  .loadForRequest(Uri.parse(
                                                      'http://10.0.2.2:4000'));
                                              String cookieHeader = cookies
                                                  .map((cookie) =>
                                                      "${cookie.name}=${cookie.value}")
                                                  .join("; ");

                                              log("Cookies before request: ${await cookieJar.loadForRequest(Uri.parse('http://10.0.2.2:4000'))}");

                                              // Create FormData with the audio file
                                              final formData =
                                                  FormData.fromMap({
                                                'uploadTime': returnDateNow(),
                                                'audio': await MultipartFile
                                                    .fromFile(
                                                  filePath,
                                                  filename:
                                                      p.basename(filePath),
                                                ),
                                              });

                                              // Send the request with cookies
                                              final response = await dio.post(
                                                "/predict",
                                                data: formData,
                                                options: Options(
                                                  headers: {
                                                    "Content-Type":
                                                        "multipart/form-data",
                                                    "Cookie":
                                                        cookieHeader, // Attach cookies manually
                                                  },
                                                ),
                                              );

                                              // Handle the response
                                              final prediction =
                                                  response.data['prediction'];
                                              BlocProvider.of<DetectionCubit>(
                                                      context)
                                                  .addAudio(
                                                      filePath, prediction);
                                            } catch (e) {
                                              log("Error: $e");
                                            }

                                            BlocProvider.of<LoadPageCubit>(
                                                    context)
                                                .setLoading(false);
                                          }
                                        },
                                        text: S.of(context).detect,
                                      ),
                              );
                            },
                          ),
                        );
                      },
                    ),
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
                        // url :    p.Style.url
                        // name:   fileName
                        // real or fake: true or false
                        // time :audio.timestamp.toString()
                        SizedBox(height: screenHeight * 0.03),
                        BlocBuilder<DetectionCubit, DetectionStates>(
                          builder: (context, state) {
                            if (state is DetectionLoading) {
                              return CircularProgressIndicator();
                            }
                            if (state is AudioLoaded &&
                                state.audios.isNotEmpty) {
                              return Column(
                                children: state.audios.map((audio) {
                                  final String fileName = p
                                      .basenameWithoutExtension(audio.filePath);

                                  return Column(
                                    children: [
                                      AudioFileWidget(
                                        audioName: fileName,
                                        timestamp: audio.timestamp.toString(),
                                        isFake: audio.prediction == 'Fake',
                                        audioUrl: audio.filePath,
                                        onPressed: () {
                                          BlocProvider.of<DetectionCubit>(
                                                  context)
                                              .removeAudio(audio.filePath);
                                        },
                                      ),
                                      SizedBox(height: 20),
                                    ],
                                  );
                                }).toList(),
                              );
                            }
                            return Center(
                              child: Text("No audio detected yet.",
                                  style: TextStyle(color: Colors.white)),
                            );
                          },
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
