// import 'dart:typed_data';
// import 'dart:developer';
// import 'package:deepfake/core/dependency_injection/service_locator.dart';
// import 'package:dio/dio.dart';


// class AudioData {
//   final Uint8List audioData;
//   final String typeOfAudio;

//   AudioData({required this.audioData, required this.typeOfAudio});
// }

// Future<List<AudioData>> fetchAudios() async {
//   final dio = getIt.get<Dio>();
//   try {
//     final response = await dio.get(
//       'http://10.0.2.2:4000/game',
//       options: Options(responseType: ResponseType.json),
//     );

//     // ✅ Debugging: Print the raw response
//     log("Raw Response: ${response.data}");
//     log("Response Type: ${response.data.runtimeType}");

//     // Ensure response is a list
//     if (response.data is! List) {
//       throw Exception(
//           "Unexpected response format: Expected a list, got ${response.data.runtimeType}");
//     }

//     final List<dynamic> audioList = response.data;

//     return audioList.map((audio) {
//       log("Audio Entry Type: ${audio.runtimeType}"); // Debug each entry
//       log("Audio Data Type: ${audio['audioData'].runtimeType}"); // Debug audioData field

//       // Ensure audioData is a valid list before converting
//       if (audio['audioData'] is! List) {
//         throw Exception(
//             "Invalid audioData format: ${audio['audioData'].runtimeType}");
//       }

//       final Uint8List audioData =
//           Uint8List.fromList(List<int>.from(audio['audioData']));
//       final String typeOfAudio = audio['typeofaudio'] as String;

//       return AudioData(audioData: audioData, typeOfAudio: typeOfAudio);
//     }).toList();
//   } catch (e) {
//     log("Error fetching audios: $e");
//     return [];
//   }
// }
