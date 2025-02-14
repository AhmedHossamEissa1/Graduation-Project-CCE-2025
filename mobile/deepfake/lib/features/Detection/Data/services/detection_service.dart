import 'dart:developer';

import 'package:dio/dio.dart';

class DetectionService {
  final Dio dio;

  DetectionService(this.dio);
  Future<void> sendMessage(String text) async {
    log("Sending text: $text");
    try {
      // Replace with your actual endpoint. For Android emulator use 10.0.2.2.
      final response = await dio.post(
        'http://10.0.2.2:4000/sendMessage',
        data: {'message': text},
      );
      log("Response from HTTP: ${response.data}");
    } catch (e) {
      log("Error sending message: $e");
    }
    // controller.clear();
  }
}
