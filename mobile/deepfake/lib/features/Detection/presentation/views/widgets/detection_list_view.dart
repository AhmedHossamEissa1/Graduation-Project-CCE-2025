import 'package:deepfake/features/Detection/presentation/manager/detection_cubit/detection_cubit.dart';
import 'package:deepfake/features/Detection/presentation/manager/detection_cubit/detection_states.dart';
import 'package:deepfake/features/Detection/presentation/views/widgets/audio_file_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path/path.dart' as p;

class DetectionListView extends StatelessWidget {
  const DetectionListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DetectionCubit, DetectionStates>(
                          builder: (context, state) {
                            if (state is DetectionLoading) {
                              return const CircularProgressIndicator();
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
                                      const SizedBox(height: 20),
                                    ],
                                  );
                                }).toList(),
                              );
                            }
                            return const Center(
                              child: Text("No audio detected yet.",
                                  style: TextStyle(color: Colors.white)),
                            );
                          },
                        );
  }
}
