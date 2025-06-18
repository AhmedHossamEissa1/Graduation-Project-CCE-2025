import 'dart:developer';
import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cookie_jar/cookie_jar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import 'package:deepfake/core/utils/back_end_endpoints.dart';
import 'package:deepfake/features/Detection/presentation/manager/detection_cubit/detection_cubit.dart';
import 'package:deepfake/features/Detection/presentation/manager/detection_cubit/detection_states.dart';
import 'package:deepfake/features/Detection/presentation/views/widgets/audio_file_widget.dart';

class UserAudio {
  final String filePath;
  final DateTime timestamp;
  final String prediction;

  UserAudio({
    required this.filePath,
    required this.timestamp,
    required this.prediction,
  });

  factory UserAudio.fromJson(Map<String, dynamic> json) {
    final basePath = BackEndEndpoints.baseUrl;
    final fullUrl = Uri.parse(basePath).resolve(json['file_name']).toString();
    return UserAudio(
      filePath: fullUrl,
      timestamp: DateTime.parse(json['date']),
      prediction: json['detection_value'] ?? 'Unknown',
    );
  }
}

class DetectionListView extends StatefulWidget {
  const DetectionListView({super.key});

  @override
  State<DetectionListView> createState() => _DetectionListViewState();
}

class _DetectionListViewState extends State<DetectionListView> {
  List<UserAudio> recentAudios = [];
  bool loadingAudios = true;
  String? error;

  @override
  void initState() {
    super.initState();
    fetchRecentAudios();
  }

  Future<void> fetchRecentAudios() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final cookieJar = PersistCookieJar(storage: FileStorage(dir.path));

      final dio = getIt.get<Dio>()
        ..options.baseUrl = BackEndEndpoints.baseUrl
        ..interceptors.add(CookieManager(cookieJar));

      final cookies =
          await cookieJar.loadForRequest(Uri.parse(BackEndEndpoints.baseUrl));
      final headers = {
        'Cookie': cookies.map((c) => '${c.name}=${c.value}').join('; ')
      };

      final response = await dio.get(
        '/userDataWithAudio',
        options: Options(headers: headers),
      );

      if (response.statusCode == 200) {
        final List data = response.data;
        final audios = data.take(5).map((json) => UserAudio.fromJson(json)).toList();
        setState(() {
          recentAudios = audios;
          loadingAudios = false;
        });

        for (var audio in audios) {
          log("✅ Loaded audio: ${audio.filePath}");
        }
      } else {
        setState(() {
          error = 'Failed to fetch audios';
          loadingAudios = false;
        });
      }
    } catch (e) {
      log("❌ Error fetching audios: $e");
      setState(() {
        error = 'An error occurred while loading recent audios.';
        loadingAudios = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          if (loadingAudios)
            const Padding(
              padding: EdgeInsets.all(16),
              child: CircularProgressIndicator(),
            )
          else if (error != null)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(error!, style: const TextStyle(color: Colors.red)),
            )
          else if (recentAudios.isNotEmpty)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    '🕓 Recently Detected Audios',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
                ...recentAudios.map((audio) {
                  final fileName = p.basenameWithoutExtension(audio.filePath);
                  return Column(
                    children: [
                      AudioFileWidget(
                        audioName: fileName,
                        timestamp: audio.timestamp.toString(),
                        isFake: audio.prediction == 'Fake',
                        audioUrl: audio.filePath,
                        onPressed: () {
                          setState(() {
                            recentAudios.removeWhere((a) => a.filePath == audio.filePath);
                          });
                          BlocProvider.of<DetectionCubit>(context)
                              .removeAudio(audio.filePath);
                        },
                      ),
                      const SizedBox(height: 20),
                    ],
                  );
                }).toList(),
              ],
            ),

          const Divider(color: Colors.white54, height: 40),

          BlocBuilder<DetectionCubit, DetectionStates>(
            builder: (context, state) {
              if (state is DetectionLoading) {
                return const CircularProgressIndicator();
              }
              if (state is AudioLoaded && state.audios.isNotEmpty) {
                return Column(
                  children: state.audios.map((audio) {
                    final fileName = p.basenameWithoutExtension(audio.filePath);
                    return Column(
                      children: [
                        AudioFileWidget(
                          audioName: fileName,
                          timestamp: audio.timestamp.toString(),
                          isFake: audio.prediction == 'Fake',
                          audioUrl: audio.filePath,
                          onPressed: () {
                            BlocProvider.of<DetectionCubit>(context)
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
                child: Text("", style: TextStyle(color: Colors.white)),
              );
            },
          ),
        ],
      ),
    );
  }
}
